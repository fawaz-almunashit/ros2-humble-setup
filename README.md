# TASK-4

# ROS 2 Humble Installation on Ubuntu Linux

## Objective

The objective of this task is to install Ubuntu 22.04 Linux, install and run ROS 2 Humble, configure the ROS 2 environment, and verify that ROS 2 is working correctly.

## Requirements

- Ubuntu 22.04 LTS
- ROS 2 Humble
- Internet connection
- Computer with sufficient storage
- Terminal

## 1. Installing Ubuntu Linux

The first step was to install Ubuntu 22.04 LTS as the Linux operating system.

Ubuntu 22.04 was downloaded and installed on the computer. During the installation, the standard installation option was selected and the required disk space was allocated.

After the installation was completed, the computer was restarted and Ubuntu was opened successfully.

The Ubuntu desktop and Terminal were tested to make sure that the Linux system was working correctly before installing ROS 2.

## 2. Updating Ubuntu

After opening Ubuntu, the system packages were updated using the Terminal.

The package list was updated with:

sudo apt update

The installed packages were then upgraded using:

sudo apt upgrade

After the update process finished, Ubuntu was ready for the ROS 2 installation.

## 3. Installing ROS 2 Humble

ROS 2 Humble was selected because it is compatible with Ubuntu 22.04.

The required ROS 2 repositories and dependencies were prepared first.

The ROS 2 Humble Desktop installation was then started using the Ubuntu package manager.

The installation was allowed to finish completely because ROS 2 contains a large number of packages and dependencies.

After the installation finished, the ROS 2 environment was loaded using:

source /opt/ros/humble/setup.bash

## 4. Configuring ROS 2

To make ROS 2 available automatically every time the Terminal is opened, the ROS 2 setup file was added to the Bash configuration:

echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

The configuration was then reloaded:

source ~/.bashrc

After this step, ROS 2 commands could be used directly without manually loading the setup file every time.

## 5. Running ROS 2

After installing and configuring ROS 2, the Terminal was used to check that the ROS 2 command was available.

The following command was entered:

ros2 --version

The ROS distribution was also checked using:

echo $ROS_DISTRO

The expected result was:

humble

This confirmed that ROS 2 Humble was installed and the correct ROS environment was active.

## 6. Testing the ROS 2 Environment

A basic ROS 2 command was used to make sure that the ROS 2 command-line tools were working correctly:

ros2 node list

The command executed successfully and confirmed that the ROS 2 environment was running correctly.

The ROS 2 installation and environment were therefore considered ready for use.

## 7. Problems Encountered

### Problem 1: Ubuntu Package Update Took Time

The first system update took some time because Ubuntu needed to download and update several packages.

### Solution

The update process was allowed to finish completely before starting the ROS 2 installation.

The system was then checked again to make sure there were no package errors.

### Problem 2: ROS 2 Command Was Not Found

After installing ROS 2, the following command was initially entered:

ros2 --version

The Terminal showed that the ROS 2 command was not available.

### Cause

The ROS 2 environment had not been loaded in the current Terminal session.

### Solution

The ROS 2 setup file was loaded manually:

source /opt/ros/humble/setup.bash

The command was then tested again:

ros2 --version

After loading the environment, the command worked correctly.

## 8. Problem: ROS_DISTRO Was Empty

When checking the ROS distribution using:

echo $ROS_DISTRO

the Terminal did not display humble.

### Solution

The ROS 2 environment was loaded again:

source /opt/ros/humble/setup.bash

The distribution was checked again:

echo $ROS_DISTRO

The result was:

humble

This confirmed that the correct ROS 2 distribution was active.

## 9. Problem: ROS 2 Did Not Load Automatically

After closing and reopening the Terminal, the ROS 2 commands were not available automatically.

### Cause

The ROS 2 setup file had not been added to the Bash startup configuration.

### Solution

The following command was used:

echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc

Then the configuration was reloaded:

source ~/.bashrc

After restarting the Terminal, ROS 2 was available automatically.

## 10. Final Verification

The final installation was checked using the following commands:

source /opt/ros/humble/setup.bash

ros2 --version

echo $ROS_DISTRO

ros2 node list

The ROS distribution returned:

humble

The ROS 2 commands executed successfully without errors.

This confirmed that Ubuntu 22.04 was installed correctly, ROS 2 Humble was installed successfully, the ROS 2 environment was configured, and ROS 2 was ready to use.

## Conclusion

Ubuntu 22.04 Linux was successfully installed and prepared for ROS 2 development.

ROS 2 Humble was then installed on Ubuntu, the required environment was configured, and the ROS 2 command-line tools were tested.

Some configuration problems were encountered during the process, including the ROS 2 command not being recognized and the ROS_DISTRO variable not being available. These problems were solved by loading the ROS 2 setup file and adding it to the .bashrc configuration.

The final tests confirmed that the active ROS distribution was humble and that the ROS 2 environment was working correctly.
