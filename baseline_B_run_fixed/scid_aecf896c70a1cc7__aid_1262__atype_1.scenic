"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_aecf896c70a1cc7__aid_1262__atype_1.json
# The ego vehicle is placed on the south approach and travels north.
# Approach lane indices: south [0,1], east [2,3], north [4,5], west [6,7].
# The inside lane is identified by the presence of a left-turn maneuver.
# The outside lane is the other lane in the corresponding incoming pair.

param map = '/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr'
param carla_map = 'Town05'
model scenic.simulators.carla.model

from scenic.domains.driving.roads import ManeuverType

VEHICLE_BLUEPRINT = "vehicle.lincoln.mkz_2017"

intersection = list(filter(lambda i: i.is4Way, network.intersections))[10]
south_lanes = [intersection.incomingLanes[0], intersection.incomingLanes[1]]
east_lanes = [intersection.incomingLanes[2], intersection.incomingLanes[3]]
north_lanes = [intersection.incomingLanes[4], intersection.incomingLanes[5]]
west_lanes = [intersection.incomingLanes[6], intersection.incomingLanes[7]]

def select_maneuver(lanes, maneuver_type):
    candidates = [m for lane in lanes for m in lane.maneuvers
                  if m.intersection is intersection and m.type == maneuver_type]
    if candidates:
        return candidates[0]
    fallback = [m for lane in lanes for m in lane.maneuvers
                if m.intersection is intersection]
    return fallback[0]

def trajectory_for(maneuver):
    if maneuver.connectingLane is None:
        return [maneuver.startLane, maneuver.endLane]
    return [maneuver.startLane, maneuver.connectingLane, maneuver.endLane]

def incoming_lanes(side):
    if side == 'south':
        return south_lanes
    if side == 'east':
        return east_lanes
    if side == 'north':
        return north_lanes
    return west_lanes

behavior SceneVehicleBehavior(target_speed, trajectory):
    do FollowTrajectoryBehavior(target_speed=target_speed, trajectory=trajectory)

# Ego maneuver and route
ego_maneuver = select_maneuver(south_lanes, ManeuverType.STRAIGHT)
ego_trajectory = trajectory_for(ego_maneuver)
ego_spawn = OrientedPoint in ego_maneuver.startLane.centerline
ego = Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: constant speed.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is stationary. Surrounding agent agent number 0 is 13 meters in front of the ego agent and 8 meters on the right. Surrounding agent agent number 0 is 7 meters away from the intersection center.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 2 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is 17 meters on the right and 12 meters in front of the ego agent. Surrounding agent agent number 1 is 15 meters away from the intersection center.
adversary1_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: decelerating.

# Surrounding agent #200: pedestrian; Surrounding agent agent number 200 is a pedestrian. Surrounding agent agent number 200's current speed is 1 m/s. Surrounding agent agent number 200 is moving at a constant speed. Surrounding agent agent number 200 is 11 meters in front of the ego agent and 9 meters on the left. Surrounding agent agent number 200 is 11 meters away from the intersection center.
pedestrian_200_sidewalk = incoming_lanes('south')[0].group.sidewalk
pedestrian_200_spawn = OrientedPoint on pedestrian_200_sidewalk.centerline
pedestrian_200 = Pedestrian at pedestrian_200_spawn

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is at a stop sign and not moving while the ego agent is exiting the intersection.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent as it is decelerating and approaching a stop sign while the ego agent is exiting the intersection.
# Interaction: Surrounding agent agent number 200 will yield to the ego agent as the pedestrian is approaching a crosswalk and the ego agent is exiting the intersection.
# Interaction: The ego agent intends to continue exiting the intersection. It will proceed as there are no traffic controls on its side to respond to. Surrounding agent agent number 0 and surrounding agent agent number 1 are both at stop signs and will yield to the ego agent, while surrounding agent agent number 200, a pedestrian, is also likely to yield as the ego agent has the right of way while exiting the intersection.

terminate after 8 seconds