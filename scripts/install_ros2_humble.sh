#!/usr/bin/env bash
# Install ROS 2 Humble Desktop on Ubuntu 22.04.
# Follows the official guide:
# https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html
set -euo pipefail

SETUP_FILE=/opt/ros/humble/setup.bash
SOURCE_REPO=https://github.com/ros-infrastructure/ros-apt-source

# shellcheck source=/dev/null
. /etc/os-release
CODENAME=${UBUNTU_CODENAME:-${VERSION_CODENAME:-}}
if [[ "$CODENAME" != "jammy" ]]; then
  echo "ROS 2 Humble needs Ubuntu 22.04 (jammy). This system is '${CODENAME:-unknown}'." >&2
  exit 1
fi

echo "==> 1/5 UTF-8 locale and base tools"
sudo apt-get update
sudo apt-get install -y locales curl software-properties-common
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8

echo "==> 2/5 ROS 2 package repository"
sudo add-apt-repository -y universe
version=$(curl -fsSL -o /dev/null -w '%{url_effective}' "$SOURCE_REPO/releases/latest")
version=${version##*/}
curl -fL -o /tmp/ros2-apt-source.deb \
  "$SOURCE_REPO/releases/download/${version}/ros2-apt-source_${version}.${CODENAME}_all.deb"
sudo dpkg -i /tmp/ros2-apt-source.deb

echo "==> 3/5 System update"
# Upgrading first matters: on a fresh 22.04 system, installing ROS 2 before
# systemd and udev are updated can remove critical packages.
sudo apt-get update
sudo apt-get upgrade -y

echo "==> 4/5 ROS 2 Humble Desktop"
sudo apt-get install -y ros-humble-desktop

echo "==> 5/5 Load ROS 2 in every new terminal"
line="source $SETUP_FILE"
touch ~/.bashrc
grep -qxF "$line" ~/.bashrc || echo "$line" >> ~/.bashrc

echo "Done. Open a new terminal, then run scripts/verify_ros2.sh"
