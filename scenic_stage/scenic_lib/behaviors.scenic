"""
behaviors.scenic — Canonical behavior library for the English-to-Scenic pipeline.

All scenarios import this module via:
    from scenic_lib.behaviors import *

DO NOT reimplement these behaviors in individual scenario files.
See behaviors.md for authoritative semantics.

Written for Scenic 2.1.0b4 + CARLA 0.9.13.

Note: This file does NOT declare `param map` or `param carla_map` — those
must be declared by the top-level scenario file that imports this module.
"""

model scenic.simulators.carla.model 

##############################
# CONSTANTS                  #
##############################

BRAKE_DECEL = 4.0          # m/s^2, nominal deceleration (documentary; SetBrakeAction uses [0,1])
STOP_BUFFER = 2.0          # m, before intersection boundary for yield stop
CLEARED_MARGIN = 1.0       # m,  past intersection boundary to count as "cleared"
RESUME_ACCEL = 2.0         # m/s^2,  acceleration after yield 
STOP_TOLERANCE = 0.5       # m, tolerance for "reached stop location"
SPEED_EPSILON = 0.1        # m/s, if lower than this then agent is considered stopped

##############################
# BEHAVIORS                  #
##############################

behavior FollowTrajectory(trajectory, target_speed):
    """
    Canonical follow_trajectory. Thin wrapper over Scenic's built-in
    FollowTrajectoryBehavior. Provides a named entry point matching the schema.
    """
    do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)


behavior YieldTo(trajectory, target_speed, other, intersection):
    """
    yield_to <other>:
        1. Follow trajectory until STOP_BUFFER meters before intersection
        2. Brake to full stop
        3. Wait until `other` has fully cleared the intersection
        4. Resume trajectory at target_speed
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to intersection) <= STOP_BUFFER:
        while self.speed > SPEED_EPSILON:
            take SetBrakeAction(1.0)
        while (distance from other to intersection) < CLEARED_MARGIN:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)


behavior YieldToAny(trajectory, target_speed, others, intersection, yield_to_ego=False):
    """
    yield_to <id1>, <id2>, ...   (multi-agent form of YieldTo; added after the
    verified v1 set, so it needs its own CARLA verification):
        1. Follow trajectory until STOP_BUFFER meters before intersection
        2. Brake to full stop
        3. Wait until NONE of the cars in `others` is in/at the intersection
        4. Resume trajectory at target_speed

    `others` is a list of Car objects that were declared BEFORE this car.

    If yield_to_ego is True, the ego car is added to the list at run time.
    Use this for an adversary that must yield to the ego: the ego is declared
    last, so it cannot be passed in `others` when the adversary is built.

    The wait test is the same one YieldTo uses (a car counts as "in the
    intersection" while its distance to it is below CLEARED_MARGIN), applied
    to every car in the list.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to intersection) <= STOP_BUFFER:
        while self.speed > SPEED_EPSILON:
            take SetBrakeAction(1.0)
        targets = list(others)
        if yield_to_ego:
            targets.append(ego)
        blocked = True
        while blocked:
            blocked = False
            for other in targets:
                if (distance from other to intersection) < CLEARED_MARGIN:
                    blocked = True
            if blocked:
                take SetBrakeAction(1.0), SetThrottleAction(0.0)
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)


behavior BrakeWhenClose(trajectory, target_speed, other, threshold_distance):
    """
    brake_when_distance_to <other> <= <threshold_distance>:
        Follow trajectory until close to other, then stop permanently.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to other) <= threshold_distance:
        while True:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)


behavior StopAtLocation(trajectory, target_speed, stop_point):
    """
    stop_at <location>:
        Follow trajectory until near stop_point, then stop permanently.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to stop_point) <= STOP_TOLERANCE:
        while True:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)


behavior AccelerateWhenCloseToAgent(trajectory, initial_speed, new_speed, other, threshold_distance):
    """
    accelerate_to <new_speed> when distance_to <other> <= <threshold_distance>:
        Follow trajectory at initial_speed until agent gets within threshold_distance
        of `other`, then continue following trajectory at new_speed.

    The permanent speed change is implemented by terminating the first
    FollowTrajectoryBehavior and starting a second one with the new speed.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=initial_speed, trajectory=trajectory)
    interrupt when (distance from self to other) <= threshold_distance:
        do FollowTrajectoryBehavior(target_speed=new_speed, trajectory=trajectory)


behavior AccelerateWhenFarFromAgent(trajectory, initial_speed, new_speed, other, threshold_distance):
    """
    accelerate_to <new_speed> when distance_to <other> >= <threshold_distance>:
        Follow trajectory at initial_speed until agent is at least threshold_distance
        from `other`, then continue following trajectory at new_speed.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=initial_speed, trajectory=trajectory)
    interrupt when (distance from self to other) >= threshold_distance:
        do FollowTrajectoryBehavior(target_speed=new_speed, trajectory=trajectory)


behavior DriveThenBrake(trajectory, target_speed, spawn_point, trigger_distance):
    """
    drive_then_brake after <trigger_distance>:
        Follow trajectory at target_speed until self has traveled trigger_distance
        from `spawn_point`, then brake hard and stay stopped.

    `spawn_point` is typically the agent's spawn OrientedPoint, passed in from
    the top-level scenario so we can measure how far the agent has moved.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to spawn_point) >= trigger_distance:
        while True:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)
