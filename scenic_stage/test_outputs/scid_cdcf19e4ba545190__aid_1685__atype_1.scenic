"""
WOMD scenario cdcf19e4ba545190
Auto-generated from pipeline YAML (scenario cdcf19e4ba545190). Assumptions:
  ego distance 23.1 m from the intersection (from front/side numbers); ego lane missing: assumed
  outside; car 300 maneuver missing: assumed straight; car 308 maneuver missing: assumed straight;
  car 332 distance clamped to 45 m; car 332 maneuver missing: assumed straight; car 332 is
  behind a slower car in its lane: speed lowered from 12 to 9 m/s so it does not run into
  it; ignored yield None -> None: yielding or priority agent is empty in the YAML.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[1]
adversary1_approach_lane = intersection.incomingLanes[2]
adversary2_approach_lane = intersection.incomingLanes[0]
adversary3_approach_lane = intersection.incomingLanes[2]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.RIGHT_TURN,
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
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -23.1
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -5.1
adversary2_spawn = OrientedPoint following roadDirection from adversary2_approach_lane.centerline[-1] for -27.8
adversary3_spawn = OrientedPoint following roadDirection from adversary3_approach_lane.centerline[-1] for -45

## SCENARIO
EGO_TARGET_SPEED = 3
ADVERSARY1_TARGET_SPEED = 9
ADVERSARY2_TARGET_SPEED = 1
ADVERSARY3_TARGET_SPEED = 9
EGO_DISTANCE = 23.1

adversary1 = Car at adversary1_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(adversary1_trajectory, ADVERSARY1_TARGET_SPEED)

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
