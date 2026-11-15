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
STOP_BUFFER = 2.0          # m, default distance before the intersection boundary where a yielding car stops (each Yield behavior takes an optional stop_buffer= to stop further back, e.g. a second car queued behind the first in the same lane)
CLEARED_MARGIN = 15.0      # m, past intersection boundary to count as "cleared" -- must cover the FULL width of a real intersection crossing (typically 10-20m), not just its near edge. Was 1.0, which only confirmed the other agent had reached the intersection, not driven all the way through it -- found live: the waiting agent was resuming while the other agent was still only halfway across.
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


behavior YieldTo(trajectory, target_speed, other, other_spawn, other_distance_to_intersection, intersection, stop_buffer=STOP_BUFFER):
    """
    yield_to <other>:
        1. Follow trajectory until STOP_BUFFER meters before intersection
        2. Brake to full stop
        3. Wait until `other` has traveled far enough from ITS OWN spawn
           point to have gotten meaningfully past the intersection
        4. Resume trajectory at target_speed

    `other_spawn` is `other`'s own spawn OrientedPoint, and
    `other_distance_to_intersection` is the distance (in meters) from
    that spawn point to the intersection (i.e. `derived_layout.<other's
    agent id>.distance_from_intersection` from the input YAML) -- both
    passed in from the top-level scenario, same pattern as
    DriveThenBrake's `spawn_point` argument below.

    An earlier version of this behavior instead checked whether
    `other.position in intersection` to detect "other has arrived". That
    works for an agent driving straight through the intersection box, but
    a RIGHT_TURN maneuver often stays along the curb/corner and may never
    register as literally inside that region -- so the wait condition
    could never become true, leaving this agent braked forever. Tracking
    distance traveled from a fixed spawn point sidesteps that entirely:
    it works the same way regardless of whether `other`'s path is
    straight, turning, or anything else, since it never depends on
    region-membership geometry.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to intersection) <= stop_buffer:
        while self.speed > SPEED_EPSILON:
            take SetBrakeAction(1.0)
        while (distance from other to other_spawn) < other_distance_to_intersection + CLEARED_MARGIN:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)


behavior YieldToEgo(trajectory, target_speed, ego_spawn, ego_distance_to_intersection, intersection, stop_buffer=STOP_BUFFER):
    """
    yield_to ego, usable by an agent that must be DECLARED BEFORE `ego`
    in the scenario file (e.g. because it's not the last Car statement).

    Identical to YieldTo, except it references the global `ego` object
    directly inside the behavior body instead of taking `other` as a
    constructor argument. A behavior's body doesn't start running until
    the dynamic simulation phase, by which point every top-level `Car =
    ...` statement -- including `ego = Car at ...` -- has already
    executed, so `ego` resolves correctly here via ordinary Python
    late-binding even though this behavior is attached to an object
    declared earlier in the file. (Passing `ego` in as a constructor
    argument, as YieldTo above does with `other`, does NOT work for this
    case: that argument is evaluated immediately, at Car-creation time,
    when `ego` doesn't exist as a name yet. `ego_spawn` and
    `ego_distance_to_intersection` DO need to be passed as arguments,
    though -- they're just plain values, not the `ego` object itself, so
    there's no forward-reference problem passing them in directly.)

    See the docstring on YieldTo above for why this tracks distance
    traveled from `ego_spawn` instead of testing `ego.position in
    intersection` -- the same right-turn failure mode applies here.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to intersection) <= stop_buffer:
        while self.speed > SPEED_EPSILON:
            take SetBrakeAction(1.0)
        while (distance from ego to ego_spawn) < ego_distance_to_intersection + CLEARED_MARGIN:
            take SetBrakeAction(1.0), SetThrottleAction(0.0)
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)


behavior YieldToAny(trajectory, target_speed, others, other_spawns, other_distances, intersection, yield_to_ego=False, ego_spawn=None, ego_distance_to_intersection=0, stop_buffer=STOP_BUFFER):
    """
    yield_to <id1>, <id2>, ...   (several cars at once; NOT yet verified in CARLA)
        1. Follow trajectory until STOP_BUFFER meters before intersection
        2. Brake to full stop
        3. Wait until EVERY listed car has traveled far enough from ITS OWN
           spawn point to have gotten past the intersection (same test as
           YieldTo and YieldToEgo, applied to each car)
        4. Resume trajectory at target_speed

    `others` is a list of Car objects declared BEFORE this car. `other_spawns`
    and `other_distances` are lists in the same order: each car's spawn
    OrientedPoint and its distance_from_intersection from the YAML.

    If yield_to_ego is True the ego is added at run time (it is declared
    last, so it cannot be passed in `others`). `ego_spawn` and
    `ego_distance_to_intersection` then describe the ego, as in YieldToEgo.
    """
    try:
        do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)
    interrupt when (distance from self to intersection) <= stop_buffer:
        while self.speed > SPEED_EPSILON:
            take SetBrakeAction(1.0)
        blocked = True
        while blocked:
            blocked = False
            for i in range(len(others)):
                if (distance from others[i] to other_spawns[i]) < other_distances[i] + CLEARED_MARGIN:
                    blocked = True
            if yield_to_ego:
                if (distance from ego to ego_spawn) < ego_distance_to_intersection + CLEARED_MARGIN:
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