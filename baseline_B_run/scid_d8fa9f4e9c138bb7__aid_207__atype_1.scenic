"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_d8fa9f4e9c138bb7__aid_207__atype_1.json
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
ego_spawn = new OrientedPoint in ego_maneuver.startLane.centerline
ego = new Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1 is not moving. Surrounding agent agent number 1 is 18 meters on the right and 6 meters behind the ego agent. Surrounding agent agent number 1 is on the same side of the intersection as the ego agent. Yes, surrounding agent agent number 1 is approaching a stop sign.
agent_1_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_1_trajectory = trajectory_for(agent_1_maneuver)
agent_1_spawn = new OrientedPoint in agent_1_maneuver.startLane.centerline
agent_1 = new Car at agent_1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_1_trajectory)
require 0 <= (distance from agent_1 to intersection) <= 2.5
# Agent 1 motion status from JSON: stationary.

# Surrounding agent #200: pedestrian; Surrounding agent agent number 200 is a pedestrian. Surrounding agent agent number 200 is not moving. Surrounding agent agent number 200 is 6 meters on the right and 2 meters in front of the ego agent. Surrounding agent agent number 200 is departing from the intersection and is on the same side as the ego agent.
pedestrian_200_sidewalk = incoming_lanes('south')[0].group.sidewalk
pedestrian_200_spawn = new OrientedPoint on pedestrian_200_sidewalk.centerline
pedestrian_200 = new Pedestrian at pedestrian_200_spawn

# Surrounding agent #201: pedestrian; Surrounding agent agent number 201 is a pedestrian. Surrounding agent agent number 201 is not moving. Surrounding agent agent number 201 is 6 meters on the right and 3 meters in front of the ego agent. Surrounding agent agent number 201 is departing from the intersection and is on the same side as the ego agent.
pedestrian_201_sidewalk = incoming_lanes('south')[0].group.sidewalk
pedestrian_201_spawn = new OrientedPoint on pedestrian_201_sidewalk.centerline
pedestrian_201 = new Pedestrian at pedestrian_201_spawn

# Interaction: Surrounding agent agent number 200 will have no interaction with the ego agent as they are both departing from the intersection and there is no indication of a crosswalk or traffic control that would cause them to interact.
# Interaction: Surrounding agent agent number 201 will have no interaction with the ego agent as they are both departing from the intersection and there is no indication of a crosswalk or traffic control that would cause them to interact.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because it is at a stop sign and not moving, while the ego agent is already in the intersection and exiting it.
# Interaction: The ego agent intends to continue exiting the intersection. There is a stop sign in the intersection, but it does not affect the ego agent's side. Therefore, the ego agent will proceed without the need to stop, and there are no interactions with surrounding agents agent number 200 and agent number 201 that would alter its course. Surrounding agent agent number 1 will yield to the ego agent due to the stop sign, so the ego agent does not need to respond to it and will continue its path.

terminate after 8 seconds