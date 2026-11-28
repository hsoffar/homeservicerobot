# Home Service Robot

1. `mkdir -p ~/catkin_ws && cd ~/catkin_ws && git clone https://github.com/hsoffar/homeservicerobot.git src`
2. `catkin_make && source devel/setup.bash`
3. `roslaunch my_robot world.launch`
4. `roslaunch my_robot amcl.launch`
5. `rosrun rviz rviz -d ~/catkin_ws/src/rvizConfig/home_service.rviz`
6. `rosparam load ~/catkin_ws/src/pick_objects/config/zones.yaml`
7. `rosrun add_markers add_markers _mode:=home_service`
8. `rosrun pick_objects pick_objects`

Steps 3–8: new terminal each, `source ~/catkin_ws/devel/setup.bash` first.
