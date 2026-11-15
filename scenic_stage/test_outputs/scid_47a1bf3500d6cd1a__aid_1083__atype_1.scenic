"""
WOMD scenario 47a1bf3500d6cd1a
Auto-generated from pipeline YAML (scenario 47a1bf3500d6cd1a). Assumptions:
ego distance missing: used default 15 m; ego lane missing: assumed outside; car 217 maneuver
missing: assumed straight; yield ego -> 217 read as car 1083 -> car 217.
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

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.RIGHT_TURN,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

adversary1_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary1_approach_lane.maneuvers))
adversary1_trajectory = [adversary1_approach_lane, adversary1_maneuver.connectingLane, adversary1_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -15
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -22

## SCENARIO
EGO_TARGET_SPEED = 10
ADVERSARY1_TARGET_SPEED = 13
ADVERSARY1_DISTANCE = 22

adversary1 = Car at adversary1_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(adversary1_trajectory, ADVERSARY1_TARGET_SPEED)

ego = Car at ego_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior YieldTo(ego_trajectory, EGO_TARGET_SPEED, adversary1, adversary1_spawn, ADVERSARY1_DISTANCE, intersection)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
