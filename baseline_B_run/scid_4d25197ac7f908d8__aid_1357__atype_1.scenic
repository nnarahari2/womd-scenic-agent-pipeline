"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_4d25197ac7f908d8__aid_1357__atype_1.json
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
    with speed 10,
    with behavior SceneVehicleBehavior(10, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 9 m/s. Surrounding agent agent number 0 is accelerating. Surrounding agent agent number 0 is 8 meters in front of the ego agent and 7 meters on the right. Surrounding agent agent number 0 is in the intersection. Surrounding agent agent number 0 is heading in the same direction as the ego agent. Surrounding agent agent number 0 is approaching a crosswalk 3 meters ahead.
agent_0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 9,
    with behavior SceneVehicleBehavior(9, agent_0_trajectory)
require 0 <= (distance from agent_0 to intersection) <= 2.5
# Agent 0 motion status from JSON: accelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1 is not moving. Surrounding agent agent number 1 is stationary. Surrounding agent agent number 1 is 22 meters in front of the ego agent and on the same lane. Surrounding agent agent number 1 is departing from the intersection and is at the opposite side of the intersection. Surrounding agent agent number 1 is heading the opposite direction as the ego agent. Surrounding agent agent number 1 is approaching a crosswalk 0 meters ahead.
agent_1_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
agent_1_trajectory = trajectory_for(agent_1_maneuver)
agent_1_spawn = new OrientedPoint in agent_1_maneuver.startLane.centerline
agent_1 = new Car at agent_1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_1_trajectory)
require 0 <= (distance from agent_1 to intersection) <= 2.5
# Agent 1 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will have no interaction with the ego agent as they are both in the intersection but will be departing from it without any conflict.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because the ego agent is already in the intersection and has the right of way while surrounding agent agent number 1 is not moving and is at the opposite side of the intersection.
# Interaction: The ego agent intends to complete its left turn and exit the intersection. It will do so after the red arrow traffic light turns green, allowing it to proceed. Surrounding agent agent number 0 will not interact with the ego agent, and surrounding agent agent number 1 will yield as it is stationary and the ego agent has the right of way.

terminate after 8 seconds