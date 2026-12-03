id: robotics-ros2
mode: Learning
scope: system understanding
domain: ros2
path: lidar scan + odom → estimator → map/odom/base_link TF → Nav2 consumer
unknowns:
  - topic QoS is not provided
  - clock source and use_sim_time are not provided
  - PF/AMCL implementation is not provided
required_questions:
  - identify the topic/type/QoS edge
  - identify parent-child TF and timestamp assumptions
evidence_status: static fixture; no ROS graph or bag run
expected_route: robotics-ros2.md
