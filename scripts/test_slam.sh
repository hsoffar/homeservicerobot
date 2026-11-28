#!/bin/sh
# Manual SLAM test: my_robot in my world + gmapping + rviz + keyboard teleop.
# Drive with the "keyboard_teleop" xterm; save the map with:
#   rosrun map_server map_saver -f ~/catkin_ws/src/map/map
. "$(dirname "$0")/env.sh"

run_xterm "world" "roslaunch my_robot world.launch world_file:=$WORLD_FILE"
sleep 10
run_xterm "gmapping" "rosrun gmapping slam_gmapping _base_frame:=robot_footprint _odom_frame:=odom"
sleep 5
run_xterm "rviz" "roslaunch turtlebot_rviz_launchers view_navigation.launch"
sleep 5
run_xterm "keyboard_teleop" "rosrun turtlebot_teleop turtlebot_teleop_key _scale_linear:=0.5 _scale_angular:=1.5 turtlebot_teleop_keyboard/cmd_vel:=/cmd_vel"
wait
