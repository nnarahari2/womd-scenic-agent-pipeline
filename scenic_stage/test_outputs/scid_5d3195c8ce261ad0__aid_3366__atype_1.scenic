"""
WOMD scenario 5d3195c8ce261ad0
Auto-generated from pipeline YAML (scenario 5d3195c8ce261ad0). Assumptions:
ego distance missing: used default 15 m; ego lane missing: assumed outside; skipped car
949: cannot tell which approach it is on; car 947 maneuver missing: assumed straight; skipped
car 960: already exiting the intersection; ignored yield 949 -> 3366: one of the cars is
not in the scenario.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[1]
adversary1_approach_lane = intersection.incomingLanes[0]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.RIGHT_TURN,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

adversary1_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary1_approach_lane.maneuvers))
adversary1_trajectory = [adversary1_approach_lane, adversary1_maneuver.connectingLane, adversary1_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -15
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -29

## SCENARIO
EGO_TARGET_SPEED = 12
ADVERSARY1_TARGET_SPEED = 1

adversary1 = Car at adversary1_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior YieldToAny(adversary1_trajectory, ADVERSARY1_TARGET_SPEED, [], intersection, yield_to_ego=True)

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
