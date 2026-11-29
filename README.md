# Home Service Robot

## Purpose
A robot in a Gazebo house drives to a pickup spot, "picks up" a virtual object, carries it to a drop-off spot and leaves it there. Along the way it uses SLAM to map the house, AMCL to localize in that map, and the ROS navigation stack to plan its path. The object is a marker shown in RViz.

## Packages
- **my_robot**: my robot from the Where Am I project (differential drive with a Hokuyo laser). Also holds the world and AMCL/move_base launch files and the costmap configs.
- **gmapping** (slam_gmapping): laser-based SLAM. It builds a 2D occupancy grid map from `/scan` and odometry while I drive the robot around with teleop.
- **turtlebot_teleop**: keyboard control. I used it to drive the robot around the house during mapping.
- **map_server**: loads the saved map (`map/map.yaml`) and publishes it on `/map`, so AMCL and move_base can use it.
- **amcl**: localization. A particle filter matches laser scans against the map and publishes the `map -> odom` transform, which gives the robot's pose in the map.
- **move_base**: navigation. It plans a global path with navfn over the global costmap, then follows it with the DWA local planner while avoiding obstacles in the local costmap.
- **turtlebot_rviz_launchers**: ready-made RViz layout used by the mapping and navigation test scripts.
- **pick_objects** (my node): sends the pickup goal and then the drop-off goal to move_base, waiting 5 s at the pickup to simulate loading.
- **add_markers** (my node): publishes a cube marker at the pickup zone, hides it when the robot reaches the pickup, and shows it again at the drop-off once the robot gets there. It reads the robot pose from TF.

Pickup and drop-off positions are in `pick_objects/config/zones.yaml`, shared by both nodes.

## How to run
1. `mkdir -p ~/catkin_ws && cd ~/catkin_ws && git clone https://github.com/hsoffar/homeservicerobot.git src`
2. `catkin_make && source devel/setup.bash`
3. `cd src/scripts` and run any script below, e.g. `./home_service.sh`

Each script opens its nodes in separate xterm windows.

## Scripts and expected output
| Script | What you should see |
|---|---|
| `launch.sh` | Gazebo, roscore and RViz open. |
| `test_slam.sh` | Robot in Gazebo, map grows in RViz as you drive it with the keyboard in the teleop window. |
| `test_navigation.sh` | Robot localized on the map in RViz. Give a "2D Nav Goal" and it drives there. |
| `pick_objects.sh` | Robot drives to the pickup zone, prints "Reached the pickup zone", waits 5 s, drives to the drop-off zone and prints "Reached the drop-off zone". |
| `add_markers.sh` | Marker at pickup for 5 s, hidden for 5 s, then shown at drop-off (time-based, robot does not move). |
| `add_marker.sh` | Same as home_service: marker follows the robot's pickup and drop-off. |
| `home_service.sh` | Full task: marker at pickup, robot drives there, marker disappears, robot drives to drop-off, marker appears there. |
