# ROS 2 Humble on Ubuntu 22.04

[![Install test](https://github.com/fawaz-almunashit/ros2-humble-setup/actions/workflows/install-test.yml/badge.svg)](https://github.com/fawaz-almunashit/ros2-humble-setup/actions/workflows/install-test.yml)

One script installs ROS 2 Humble Desktop, and a second one proves that it works by passing a message between two nodes. The guide also covers the problems I hit during my own installation and how I solved them.

## Quick start

On a computer running Ubuntu 22.04:

```bash
git clone https://github.com/fawaz-almunashit/ros2-humble-setup.git
cd ros2-humble-setup
./scripts/install_ros2_humble.sh
```

Open a new terminal, then check the result:

```bash
./scripts/verify_ros2.sh
```

GitHub Actions runs both scripts on a clean Ubuntu 22.04 machine each time they change.

## What the install script does

1. Stops if the system is not Ubuntu 22.04, the release that Humble is packaged for.
2. Sets a UTF-8 locale.
3. Enables the Universe repository and adds the ROS 2 package source.
4. Upgrades the system **before** installing ROS 2. On a fresh 22.04 system, skipping this step can remove critical packages.
5. Installs `ros-humble-desktop`: ROS 2, RViz, the demos and the tutorials.
6. Adds the setup file to `~/.bashrc` once, so ROS 2 loads in every new terminal.

The steps follow the [official installation guide](https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html).

## How the check works

An installation can finish without errors and still not work. [`verify_ros2.sh`](scripts/verify_ros2.sh) therefore starts a real node and waits for a real message:

```mermaid
flowchart LR
    A[talker node<br>demo_nodes_cpp] -->|publishes std_msgs/String| B([topic /chatter])
    B -->|subscribes| C[ros2 topic echo --once]
    C --> D{message within<br>30 seconds?}
    D -->|yes| E[exit code 0]
    D -->|no| F[exit code 1]
```

```bash
ros2 run demo_nodes_cpp talker > /dev/null 2>&1 &
talker=$!
trap 'kill "$talker" 2> /dev/null || true; pkill -f demo_nodes_cpp/talker 2> /dev/null || true' EXIT

if message=$(timeout 30 ros2 topic echo --once /chatter std_msgs/msg/String); then
  echo "OK    received from the talker node: $(head -n 1 <<< "$message")"
else
  echo "FAIL  no message arrived on /chatter within 30 seconds" >&2
  exit 1
fi
```

- One message proves the whole chain: the environment, the node, how nodes find each other, and the delivery of messages.
- `trap` stops the talker in every case, also when the check fails.
- The exit code lets other scripts and GitHub Actions use the result.

## Check it by hand

Terminal 1:

```bash
ros2 run demo_nodes_cpp talker
```

Terminal 2:

```bash
ros2 run demo_nodes_py listener
```

The listener should print the messages that the talker sends. More checks:

```bash
echo $ROS_DISTRO       # humble
ros2 node list         # nodes that are running now
ros2 doctor --report   # full report on the installation
```

## Problems and fixes

| Problem | Cause | Fix |
| --- | --- | --- |
| `ros2: command not found` right after installing | The current terminal has not loaded ROS 2 | `source /opt/ros/humble/setup.bash` |
| `echo $ROS_DISTRO` prints nothing | Same cause: the setup file sets this variable | `source /opt/ros/humble/setup.bash` |
| ROS 2 is missing again in every new terminal | The setup file is not in the Bash startup file | `echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc` |
| The first update takes a long time | A fresh Ubuntu has many pending updates | Let it finish before installing ROS 2 |

## Remove ROS 2

```bash
sudo apt remove '~nros-humble-*' && sudo apt autoremove
```

Then delete the `source /opt/ros/humble/setup.bash` line from `~/.bashrc`.

---

Written by [Fawaz Saeed Al Munashit](https://github.com/fawaz-almunashit) during the Robotics and AI internship at Smart Methods Est., 2026.
