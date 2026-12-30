#!/usr/bin/env bash
# Check a ROS 2 Humble installation by passing a real message between two nodes.
set -eo pipefail

SETUP_FILE=/opt/ros/humble/setup.bash
if [[ ! -f "$SETUP_FILE" ]]; then
  echo "FAIL  $SETUP_FILE not found: ROS 2 Humble is not installed" >&2
  exit 1
fi
# shellcheck source=/dev/null
source "$SETUP_FILE"

[[ "$ROS_DISTRO" == "humble" ]] || { echo "FAIL  ROS_DISTRO is '$ROS_DISTRO'" >&2; exit 1; }
echo "OK    ROS_DISTRO is humble"

command -v ros2 > /dev/null || { echo "FAIL  the ros2 command is missing" >&2; exit 1; }
echo "OK    the ros2 command is available"

ros2 run demo_nodes_cpp talker > /dev/null 2>&1 &
talker=$!
trap 'kill "$talker" 2> /dev/null || true; pkill -f demo_nodes_cpp/talker 2> /dev/null || true' EXIT

if message=$(timeout 30 ros2 topic echo --once /chatter std_msgs/msg/String); then
  echo "OK    received from the talker node: $(head -n 1 <<< "$message")"
else
  echo "FAIL  no message arrived on /chatter within 30 seconds" >&2
  exit 1
fi

echo "ROS 2 Humble is ready."
