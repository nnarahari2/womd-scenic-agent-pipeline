"""
WOMD scenario aecf896c70a1cc7
Auto-generated from pipeline YAML (scenario aecf896c70a1cc7). Assumptions: ego
distance missing: used default 15 m; ego lane missing: assumed outside; skipped car 686:
cannot tell which approach it is on; skipped car 688: cannot tell which approach it is on;
skipped agent #200: no car id (pedestrian or other, not supported); ignored yield 686 ->
1262: one of the cars is not in the scenario; ignored yield 688 -> 1262: one of the cars
is not in the scenario; ignored yield surrounding agent -> 1262: one of the cars is not
in the scenario.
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
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -15

## SCENARIO
EGO_TARGET_SPEED = 7

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
