# ros-ws-cleaner
ros-ws-cleaner for cleaning the **~/catkin_ws/src** directory for ROS1 (Noetic Ninjemys) in Ubuntu 20.04 LTS (Focal Fossa) with the **clean_ros_ws** instruction.

## Installing the .deb package: Instructions to run clean_ros_ws

Run the below instructions after downloading the .deb file at this URL _(version: 1.0.1)_: https://bit.ly/ros-ws-cleaner_10-1_all

### Install the package locally:
<code>$ sudo apt install ./ros-ws-cleaner_1.0-1_all.deb</code>

### Verify installation:
<code>$ which clean_ros_ws</code>

### To fully clean your ROS1 (Noetic Ninjemys) ~/catkin_ws/src directory:
<code>$ clean_ros_ws</code>

## Ensure that the script had removed ALL packages & files in the ~/catkin_ws/src directory, EXCEPT for these:

1. Package: turtlebot3
2. Package: turtlebot3_msgs
3. Package: turtlebot3_simulations
4. Package: DynamixelSDK
5. File: CMakeLists.txt

TQ!
