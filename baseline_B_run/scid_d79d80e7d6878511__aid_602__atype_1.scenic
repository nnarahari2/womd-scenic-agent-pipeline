"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_d79d80e7d6878511__aid_602__atype_1.json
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
ego_maneuver = select_maneuver(south_lanes, ManeuverType.RIGHT_TURN)
ego_trajectory = trajectory_for(ego_maneuver)
ego_spawn = new OrientedPoint in ego_maneuver.startLane.centerline
ego = new Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 10,
    with behavior SceneVehicleBehavior(10, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 1 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 26 meters in front of the ego agent and 13 meters on the left. Surrounding agent agent number 0 is 29 meters away from the ego agent.
agent_0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, agent_0_trajectory)
require 0 <= (distance from agent_0 to intersection) <= 2.5
# Agent 0 motion status from JSON: decelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is stationary. Surrounding agent agent number 2 is 23 meters behind the ego agent and 13 meters on the right. Surrounding agent agent number 2 is 52 meters away from the intersection center. Yes, surrounding agent agent number 2 is approaching a stop sign. The stop sign is 3 meters ahead of surrounding agent agent number 2.
agent_2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_2_trajectory = trajectory_for(agent_2_maneuver)
agent_2_spawn = new OrientedPoint in agent_2_maneuver.startLane.centerline
agent_2 = new Car at agent_2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_2_trajectory)
require 33.5 <= (distance from agent_2 to intersection) <= 38.5
# Agent 2 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is decelerating and the ego agent is accelerating while exiting the intersection.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent because it is stationary at a stop sign while the ego agent is actively exiting the intersection.
# Interaction: The ego agent intends to continue its right turn and exit the intersection. It will pass the speed bump ahead and does not need to yield to surrounding agent agent number 0 or agent number 2 as they are either decelerating or stationary at a stop sign.

terminate after 8 seconds