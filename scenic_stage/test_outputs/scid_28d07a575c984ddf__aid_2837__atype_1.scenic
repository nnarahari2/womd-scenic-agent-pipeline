"""
WOMD scenario 28d07a575c984ddf
Auto-generated from pipeline YAML (scenario 28d07a575c984ddf). Assumptions:
ego distance 11 m from the intersection (from the environment's intersection center numbers);
ego lane missing: assumed inside (the lane that allows a left turn); skipped car 894: already
exiting the intersection; skipped car 893: already exiting the intersection; skipped car
898: already exiting the intersection.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[0]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.LEFT_TURN,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -11

## SCENARIO
EGO_TARGET_SPEED = 9

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
