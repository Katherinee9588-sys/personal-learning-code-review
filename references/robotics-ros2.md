# Robotics and ROS 2 route

Use this route for ROS 2, localisation, SLAM, navigation, and robot experiment review. Treat simulation, recorded bags, and physical-robot runs as different evidence environments.

## Graph and time map

Build a table before explaining behavior:

| Element | Record | Evidence |
|---|---|---|
| node | name, namespace, executable, lifecycle | launch/source/runtime graph |
| topic | name, type, publisher/subscriber, QoS | source, `ros2 topic info`, bag |
| service/action | server/client, goal/result/feedback | source/runtime |
| TF | parent→child frame, broadcaster, timestamp | TF tree/source/log |
| clock | ROS time/system time, source, sim-time setting | params/log/bag |
| sensor | frame, rate, units, range, timestamp | message definition/runtime |

Never conclude that two nodes communicate because their variable names match. Names, types, QoS, namespaces, and remappings must line up.

## Localisation chain

Trace the actual path, not the textbook path:

```text
LiDAR/odometry → timestamp/frame conversion → motion model
→ prediction/update (PF or AMCL, if present) → pose estimate
→ TF publication → planner/controller/Nav2 consumer → robot/experiment outcome
```

For particle-filter or AMCL explanations include: state vector, motion model, measurement likelihood, resampling, initialisation, frame conventions, and what happens when weights collapse or sensors are delayed. Map each concept to code and evidence; do not assume a package's standard behavior when the project overrides parameters or callbacks.

## Nav2 and behaviour

Inspect the boundary between localisation and Nav2: which frame and topic/action carries the pose, which node owns goals, how failures/timeouts are surfaced, and whether the experiment measures navigation success or merely command publication. For lifecycle nodes, include configure/activate/error transitions when they affect the path.

## Experiment validity

Record task definition, map/world, start/goal, initial pose, sensor configuration, random seed, repetitions, metrics, baseline, failure criteria, and environment. Separate:

- `运行了`: a command/log/bag shows execution;
- `表现为`: a metric or trace shows the outcome;
- `解释为`: a causal claim supported by a controlled comparison.

One successful run is evidence of possibility, not a robust performance claim.
