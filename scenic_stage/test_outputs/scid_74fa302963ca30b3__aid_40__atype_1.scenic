"""
WOMD scenario 74fa302963ca30b3
Auto-generated from pipeline YAML (scenario 74fa302963ca30b3). Assumptions:
  ego distance 13.3 m from the intersection (from front/side numbers); ego lane missing: assumed
  outside; skipped car 2: cannot tell which approach it is on; skipped car 9: cannot tell
  which approach it is on; skipped car 15: cannot tell which approach it is on; yield surrounding_agent
  -> ego read as car 2 -> car 40; ignored yield 2 -> 40: one of the cars is not in the scenario;
  yield surrounding_agent -> ego read as car 9 -> car 40; ignored yield 9 -> 40: one of the
  cars is not in the scenario; yield surrounding_agent -> ego read as car 15 -> car 40; ignored
  yield 15 -> 40: one of the cars is not in the scenario.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[1]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -13.3

## SCENARIO
EGO_TARGET_SPEED = 11

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
