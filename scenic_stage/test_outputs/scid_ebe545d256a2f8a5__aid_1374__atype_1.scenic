"""
WOMD scenario ebe545d256a2f8a5
Auto-generated from pipeline YAML (scenario ebe545d256a2f8a5). Assumptions:
ego distance 6.1 m from the intersection (from front/side numbers); ego lane missing: assumed
inside (the lane that allows a left turn); car 1231 maneuver missing: assumed straight;
car 1233 is stationary in the YAML: speed set to 0 m/s; car 1233 maneuver missing: assumed
straight; skipped car 1247: already exiting the intersection; car 1231 moved to 14.1 m to
keep 8 m from other cars in its lane; car 1233 moved to 22.1 m to keep 8 m from other cars
in its lane.
"""

## MAP AND MODEL
param map = localPath('C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic_lib.behaviors import *

## LOCATION
intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
ego_approach_lane = intersection.incomingLanes[0]
adversary1_approach_lane = intersection.incomingLanes[0]
adversary2_approach_lane = intersection.incomingLanes[0]

## TRAJECTORIES
ego_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.LEFT_TURN,
                              ego_approach_lane.maneuvers))
ego_trajectory = [ego_approach_lane, ego_maneuver.connectingLane, ego_maneuver.endLane]

adversary1_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary1_approach_lane.maneuvers))
adversary1_trajectory = [adversary1_approach_lane, adversary1_maneuver.connectingLane, adversary1_maneuver.endLane]

adversary2_maneuver = Uniform(*filter(lambda m: m.type is ManeuverType.STRAIGHT,
                                     adversary2_approach_lane.maneuvers))
adversary2_trajectory = [adversary2_approach_lane, adversary2_maneuver.connectingLane, adversary2_maneuver.endLane]

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -6.1
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -14.1
adversary2_spawn = OrientedPoint following roadDirection from adversary2_approach_lane.centerline[-1] for -22.1

## SCENARIO
EGO_TARGET_SPEED = 7
ADVERSARY1_TARGET_SPEED = 1
ADVERSARY2_TARGET_SPEED = 0
EGO_DISTANCE = 6.1

adversary1 = Car at adversary1_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior YieldToEgo(adversary1_trajectory, ADVERSARY1_TARGET_SPEED, ego_spawn, EGO_DISTANCE, intersection)

adversary2 = Car at adversary2_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior YieldToEgo(adversary2_trajectory, ADVERSARY2_TARGET_SPEED, ego_spawn, EGO_DISTANCE, intersection)

ego = Car at ego_spawn,
   with blueprint 'vehicle.lincoln.mkz_2017',
   with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
