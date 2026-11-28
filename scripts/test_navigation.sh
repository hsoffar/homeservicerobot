#!/bin/sh
# Manual navigation test: my_robot + AMCL/move_base on the saved map + rviz.
# Use "2D Nav Goal" in rviz to send goals.
. "$(dirname "$0")/env.sh"

run_xterm "world" "roslaunch my_robot world.launch world_file:=$WORLD_FILE"
sleep 10
run_xterm "amcl" "roslaunch my_robot amcl.launch map_file:=$MAP_FILE"
sleep 5
run_xterm "rviz" "roslaunch turtlebot_rviz_launchers view_navigation.launch"
wait
