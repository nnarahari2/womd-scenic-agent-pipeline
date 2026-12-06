"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_c80566c7b3662802__aid_2697__atype_1.json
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
# Ego motion status from JSON: decelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The speed of surrounding agent agent number 0 is 1 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 26 meters in front of the ego agent and 11 meters on the right. Surrounding agent agent number 0 is 14 meters away from the intersection center. Surrounding agent agent number 0 is heading towards the intersection. Yes, surrounding agent agent number 0 is approaching a stop sign 2 meters ahead. Surrounding agent agent number 0 is approaching a crosswalk 2 meters ahead.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: decelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is stationary. Surrounding agent agent number 2 is 19 meters on the left of the ego agent and 1 meter in front. Surrounding agent agent number 2 is 25 meters away from the intersection center. Surrounding agent agent number 2 is on the left of the intersection.
adversary2_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary2_trajectory)
require 6.5 <= (distance from adversary2 to intersection) <= 11.5
# Agent 2 motion status from JSON: stationary.

# Surrounding agent #200: pedestrian; Surrounding agent agent number 200 is a pedestrian. The speed of surrounding agent agent number 200 is 2 m/s. Surrounding agent agent number 200 is moving at a constant speed. Surrounding agent agent number 200 is 5 meters on the right of the ego agent and 5 meters behind. Surrounding agent agent number 200 is 26 meters away from the intersection center. Surrounding agent agent number 200 is heading towards the intersection. Yes, surrounding agent agent number 200 is approaching a crosswalk 3 meters ahead.
pedestrian_200_sidewalk = incoming_lanes('east')[0].group.sidewalk
pedestrian_200_spawn = OrientedPoint on pedestrian_200_sidewalk.centerline
pedestrian_200 = Pedestrian at pedestrian_200_spawn

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is approaching a stop sign and the ego agent is already in the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 200 as they are moving in the same direction and there is no indication of a conflict in their paths.
# Interaction: Surrounding agent agent number 2 will have no interaction with the ego agent as it is stationary and not in the path of the ego agent.
# Interaction: The ego agent intends to continue exiting the intersection. It will not need to yield to surrounding agent agent number 200 as there is no interaction, and surrounding agent agent number 0 will yield to the ego agent due to the stop sign. Surrounding agent agent number 2 is stationary and not in the ego agent's path, so no response is needed. Therefore, the ego agent will proceed straight through the intersection.

terminate after 8 seconds