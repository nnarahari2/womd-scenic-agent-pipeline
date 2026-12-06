"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_a675349a825df638__aid_1732__atype_1.json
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
ego_maneuver = select_maneuver(south_lanes, ManeuverType.LEFT_TURN)
ego_trajectory = trajectory_for(ego_maneuver)
ego_spawn = new OrientedPoint in ego_maneuver.startLane.centerline
ego = new Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 12,
    with behavior SceneVehicleBehavior(12, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 5 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is 25 meters in front of the ego agent and 8 meters to the left. Surrounding agent agent number 0 is in the intersection. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. Surrounding agent agent number 0 is approaching a crosswalk 3 meters ahead.
agent_0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 5,
    with behavior SceneVehicleBehavior(5, agent_0_trajectory)
require 0 <= (distance from agent_0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2's current speed is 11 m/s. Surrounding agent agent number 2 is accelerating. Surrounding agent agent number 2 is 8 meters to the left and 1 meter behind the ego agent. Surrounding agent agent number 2 is departing from the intersection. Surrounding agent agent number 2 is heading the opposite direction as the ego agent. Surrounding agent agent number 2 is approaching a crosswalk 1 meter ahead.
agent_2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_2_trajectory = trajectory_for(agent_2_maneuver)
agent_2_spawn = new OrientedPoint in agent_2_maneuver.startLane.centerline
agent_2 = new Car at agent_2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 11,
    with behavior SceneVehicleBehavior(11, agent_2_trajectory)
require 0 <= (distance from agent_2 to intersection) <= 2.5
# Agent 2 motion status from JSON: accelerating.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is stationary. Surrounding agent agent number 3 is 29 meters in front of the ego agent and 13 meters to the left. Surrounding agent agent number 3 is at the opposite side of the intersection. Surrounding agent agent number 3 is heading left of the ego agent. Surrounding agent agent number 3 is at a red traffic light and is approaching a crosswalk 2 meters ahead.
agent_3_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
agent_3_trajectory = trajectory_for(agent_3_maneuver)
agent_3_spawn = new OrientedPoint in agent_3_maneuver.startLane.centerline
agent_3 = new Car at agent_3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_3_trajectory)
require 0 <= (distance from agent_3 to intersection) <= 2.5
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will have no interaction with the ego agent as they are both in the intersection but not in each other's path.
# Interaction: Surrounding agent agent number 2 will have no interaction with the ego agent as it is departing from the intersection and they are not in conflict.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent because the traffic light for surrounding agent agent number 3 is red, indicating that it must stop and allow the ego agent to proceed.
# Interaction: The ego agent intends to complete its left turn and exit the intersection, as indicated by the green traffic light and its current acceleration. It will not need to respond to surrounding agents agent number 0 and agent number 2 as there are no interactions expected with them. Surrounding agent agent number 3 will yield to the ego agent due to the red traffic light, so the ego agent will proceed without needing to respond to it.

terminate after 8 seconds