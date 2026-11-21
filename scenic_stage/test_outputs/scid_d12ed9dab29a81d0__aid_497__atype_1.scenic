"""
WOMD scenario d12ed9dab29a81d0
Auto-generated from pipeline YAML (scenario d12ed9dab29a81d0). Assumptions:
ego distance missing: used default 15 m; ego lane missing: assumed outside; skipped car
358: already exiting the intersection; car 377 distance 29 m (assumed the ego is at the
intersection centre); car 377 maneuver missing: assumed straight; car 379 distance 41 m
(assumed the ego is at the intersection centre); car 379 maneuver missing: assumed straight;
car 379 is behind a slower car in its lane: speed lowered from 14 to 13 m/s so it does not
run into it.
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
adversary2_approach_lane = intersection.incomingLanes[4]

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

## SPAWN POINTS
ego_spawn = OrientedPoint following roadDirection from ego_approach_lane.centerline[-1] for -15
adversary1_spawn = OrientedPoint following roadDirection from adversary1_approach_lane.centerline[-1] for -29
adversary2_spawn = OrientedPoint following roadDirection from adversary2_approach_lane.centerline[-1] for -41

## SCENARIO
EGO_TARGET_SPEED = 18
ADVERSARY1_TARGET_SPEED = 13
ADVERSARY2_TARGET_SPEED = 13

adversary1 = Car at adversary1_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(adversary1_trajectory, ADVERSARY1_TARGET_SPEED)

adversary2 = Car at adversary2_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(adversary2_trajectory, ADVERSARY2_TARGET_SPEED)

ego = Car at ego_spawn,
    with blueprint 'vehicle.lincoln.mkz_2017',
    with behavior FollowTrajectory(ego_trajectory, EGO_TARGET_SPEED)

## TERMINATION
terminate when (distance from ego to ego_spawn) > 30
terminate after 30 seconds
