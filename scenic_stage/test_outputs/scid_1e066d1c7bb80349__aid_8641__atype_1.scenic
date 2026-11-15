"""
WOMD scenario 1e066d1c7bb80349
Auto-generated from pipeline YAML (scenario 1e066d1c7bb80349). Assumptions:
ego distance 2.8 m from the intersection (from the environment's intersection center numbers);
ego distance clamped to 4 m; ego lane missing: assumed inside (the lane that allows a left
turn); car 3757 maneuver missing: assumed straight.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[0]
adversary1_approach_lane = intersection.incomingLanes[4]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.LEFT_TURN,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

adversary1_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary1_approach_lane.maneuvers))
adversary1_trajectory = [adversary1_approach_lane, adversary1_maneuver.connectingLane, adversary1_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -4
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -18.8

## SCENARIO
EGO_TARGET_SPEED = 6
ADVERSARY1_TARGET_SPEED = 6
ADVERSARY1_DISTANCE = 18.8

adversary1 = Car at adversary1_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(adversary1_trajectory, ADVERSARY1_TARGET_SPEED)

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior YieldTo(ego_trajectory, EGO_TARGET_SPEED, adversary1, adversary1_spawn, ADVERSARY1_DISTANCE, intersection)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
