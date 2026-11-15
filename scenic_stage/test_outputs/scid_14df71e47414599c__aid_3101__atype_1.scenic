"""
WOMD scenario 14df71e47414599c
Auto-generated from pipeline YAML (scenario 14df71e47414599c). Assumptions:
ego distance 13.6 m from the intersection (from front/side numbers); ego lane missing: assumed
outside; car 90 maneuver missing: assumed straight; car 100 maneuver missing: assumed straight;
car 85 maneuver missing: assumed straight; car 100 moved to 21.6 m to keep 8 m from other
cars in its lane; yield surrounding_agent -> ego read as car 90 -> car 3101; yield surrounding_agent
-> ego read as car 100 -> car 3101; yield surrounding_agent -> ego read as car 85 -> car
3101.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[1]
adversary1_approach_lane = intersection.incomingLanes[4]
adversary2_approach_lane = intersection.incomingLanes[0]
adversary3_approach_lane = intersection.incomingLanes[1]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

adversary1_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary1_approach_lane.maneuvers))
adversary1_trajectory = [adversary1_approach_lane, adversary1_maneuver.connectingLane, adversary1_maneuver.endLane]

adversary2_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary2_approach_lane.maneuvers))
adversary2_trajectory = [adversary2_approach_lane, adversary2_maneuver.connectingLane, adversary2_maneuver.endLane]

adversary3_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary3_approach_lane.maneuvers))
adversary3_trajectory = [adversary3_approach_lane, adversary3_maneuver.connectingLane, adversary3_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -13.6
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -12.1
adversary2_spawn = OrientedPoint following roadDirection from adversary2_approach_lane.centerline[-1] for -19.8
adversary3_spawn = OrientedPoint following roadDirection from adversary3_approach_lane.centerline[-1] for -21.6

## SCENARIO
EGO_TARGET_SPEED = 7
ADVERSARY1_TARGET_SPEED = 2
ADVERSARY2_TARGET_SPEED = 1
ADVERSARY3_TARGET_SPEED = 1
EGO_DISTANCE = 13.6

adversary1 = Car at adversary1_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior YieldToEgo(adversary1_trajectory, ADVERSARY1_TARGET_SPEED, ego_spawn, EGO_DISTANCE, intersection)

adversary2 = Car at adversary2_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior YieldToEgo(adversary2_trajectory, ADVERSARY2_TARGET_SPEED, ego_spawn, EGO_DISTANCE, intersection)

adversary3 = Car at adversary3_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior YieldToEgo(adversary3_trajectory, ADVERSARY3_TARGET_SPEED, ego_spawn, EGO_DISTANCE, intersection)

ego = Car at ego_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
