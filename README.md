# TASK-4

# ROS 2 Humble Installation

## Objective

The objective of this task is to install Ubuntu 22.04, install ROS 2 Humble, configure the ROS 2 environment, and verify that the installation is working correctly.

## Requirements

- Ubuntu 22.04
- ROS 2 Humble
- Internet connection
- Terminal
- Sufficient storage space

## 1. Preparing Ubuntu

First, Ubuntu 22.04 was installed and the system was updated before starting the ROS 2 installation.

Update the package list:

sudo apt update

Upgrade the installed packages:

sudo apt upgrade

After updating the system, the required repositories and dependencies for ROS 2 were prepared.

## 2. Installing ROS 2 Humble

ROS 2 Humble was installed using the Ubuntu package manager.

The desktop version was selected because it provides the main ROS 2 tools and packages required for development and testing.

After the installation was completed, the ROS 2 environment was loaded using:

source /opt/ros/humble/setup.bash

## 3. Configuring the ROS 2 Environment

To make ROS 2 available automatically whenever a new terminal is opened, the ROS 2 setup file was added to the Bash configuration:

echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

The configuration was then reloaded:

source ~/.bashrc

This allows ROS 2 commands to be used without manually running the setup command every time.

## 4. Verifying the Installation

The ROS 2 installation was tested using:

ros2 --version

The ROS distribution was also checked using:

echo $ROS_DISTRO

The expected result was:

humble

This confirmed that the ROS 2 Humble environment was loaded correctly.

## 5. Problems Encountered

### Problem 1: ROS 2 Command Not Found

When running:

ros2 --version

the terminal initially showed that the ROS 2 command was not found.

### Solution

The ROS 2 environment was loaded manually:

source /opt/ros/humble/setup.bash

The command was then tested again:

ros2 --version

After loading the environment, the command worked correctly.

### Problem 2: ROS_DISTRO Was Empty

When running:

echo $ROS_DISTRO

the terminal did not display humble.

### Solution

The ROS 2 environment was loaded again:

source /opt/ros/humble/setup.bash

Then the distribution was checked again:

echo $ROS_DISTRO

The result was:

humble

### Problem 3: ROS 2 Was Not Available After Restarting the Terminal

After closing and reopening the terminal, ROS 2 commands were not available automatically.

### Cause

The ROS 2 setup file had not been added to the Bash startup configuration.

### Solution

The following command was used:

echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

Then the configuration was reloaded:

source ~/.bashrc

After reopening the terminal, ROS 2 was available automatically.

### Problem 4: Installation Took a Long Time

The ROS 2 installation took some time because ROS 2 contains many packages and dependencies.

### Solution

The installation was allowed to finish completely while monitoring the terminal for package or dependency errors.

After the installation finished, the installation was verified again using:

ros2 --version

and:

echo $ROS_DISTRO

Both commands worked correctly.

## 6. Final Verification

The following commands were used for the final verification:

source /opt/ros/humble/setup.bash
ros2 --version
echo $ROS_DISTRO

The ROS distribution returned:

humble

This confirmed that ROS 2 Humble was installed and configured correctly.

## 7. Conclusion

Ubuntu 22.04 and ROS 2 Humble were successfully installed and configured.

The ROS 2 environment was added to .bashrc so that it loads automatically when a new terminal is opened.

Several common configuration problems were identified and resolved, including the ROS 2 command not being recognized, the ROS_DISTRO variable being empty, and the ROS 2 environment not loading automatically.

The final verification confirmed that the installed ROS distribution was humble.
