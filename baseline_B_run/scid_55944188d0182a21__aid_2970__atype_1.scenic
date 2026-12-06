"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_55944188d0182a21__aid_2970__atype_1.json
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
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 1 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is 11 meters behind the ego agent. Surrounding agent agent number 0 is on the same side of the intersection as the ego agent.
agent_0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, agent_0_trajectory)
require 2 <= (distance from agent_0 to intersection) <= 7
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. The current speed of surrounding agent agent number 1 is 7 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is 24 meters in front of the ego agent. Surrounding agent agent number 1 is at the opposite side of the intersection.
agent_1_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
agent_1_trajectory = trajectory_for(agent_1_maneuver)
agent_1_spawn = new OrientedPoint in agent_1_maneuver.startLane.centerline
agent_1 = new Car at agent_1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, agent_1_trajectory)
require 0 <= (distance from agent_1 to intersection) <= 2.5
# Agent 1 motion status from JSON: decelerating.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. The current speed of surrounding agent agent number 3 is 1 m/s. Surrounding agent agent number 3 is accelerating. Surrounding agent agent number 3 is 13 meters on the left of the ego agent. Surrounding agent agent number 3 is on the left of the intersection. Yes, surrounding agent agent number 3 is at a stop sign.
agent_3_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
agent_3_trajectory = trajectory_for(agent_3_maneuver)
agent_3_spawn = new OrientedPoint in agent_3_maneuver.startLane.centerline
agent_3 = new Car at agent_3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, agent_3_trajectory)
require 11.5 <= (distance from agent_3 to intersection) <= 16.5
# Agent 3 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 0 will follow the ego agent as they are both on the same lane and heading towards the intersection.
# Interaction: Surrounding agent agent number 1 will have no interaction with the ego agent as it is departing from the intersection and they are not on a collision course.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent because it is at a stop sign and the ego agent is already in the intersection.
# Interaction: The ego agent intends to continue its left turn and exit the intersection. It will do so without the need to yield to surrounding agent agent number 0 who is following behind, and there is no interaction required with surrounding agent agent number 1 who is departing the intersection. Surrounding agent agent number 3 will yield to the ego agent due to the stop sign.

terminate after 8 seconds