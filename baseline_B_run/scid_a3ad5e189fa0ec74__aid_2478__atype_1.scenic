"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_a3ad5e189fa0ec74__aid_2478__atype_1.json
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
    with speed 9,
    with behavior SceneVehicleBehavior(9, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The speed of surrounding agent agent number 0 is 7 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 24 meters in front of the ego agent and 22 meters on the right. Surrounding agent agent number 0 is on the right of the intersection and 32 meters away from the intersection center. The input does not specify the lane of surrounding agent agent number 0. Surrounding agent agent number 0 is heading towards the intersection. Surrounding agent agent number 0 is heading left of the ego agent. No, the scenario does not mention a traffic light for surrounding agent agent number 0. No, the scenario does not mention a stop sign for surrounding agent agent number 0. Yes, surrounding agent agent number 0 is approaching a crosswalk 4 meters ahead. No, the scenario does not mention a speed bump for surrounding agent agent number 0.
agent_0_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, agent_0_trajectory)
require 13.5 <= (distance from agent_0 to intersection) <= 18.5
# Agent 0 motion status from JSON: decelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. The speed of surrounding agent agent number 2 is 18 m/s. Surrounding agent agent number 2 is accelerating. Surrounding agent agent number 2 is 29 meters behind the ego agent and 15 meters on the left. Surrounding agent agent number 2 is on the same side of the intersection as the ego agent and 49 meters away from the intersection center. The input does not specify the lane of surrounding agent agent number 2. Surrounding agent agent number 2 is departing from the intersection. Surrounding agent agent number 2 is heading the opposite direction as the ego agent. No, the scenario does not mention a traffic light for surrounding agent agent number 2. No, the scenario does not mention a stop sign for surrounding agent agent number 2. No, the scenario does not mention a crosswalk for surrounding agent agent number 2. No, the scenario does not mention a speed bump for surrounding agent agent number 2.
agent_2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
agent_2_trajectory = trajectory_for(agent_2_maneuver)
agent_2_spawn = new OrientedPoint in agent_2_maneuver.startLane.centerline
agent_2 = new Car at agent_2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 18,
    with behavior SceneVehicleBehavior(18, agent_2_trajectory)
require 30.5 <= (distance from agent_2 to intersection) <= 35.5
# Agent 2 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because they are both approaching the intersection, but the ego agent has the right of way due to the green traffic light.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 2 as they are heading in opposite directions and are not close to each other.
# Interaction: The ego agent intends to continue exiting the intersection as it has the right of way with a green traffic light. It will proceed straight, and surrounding agent agent number 0 will yield to it due to the traffic light situation. There is no need for the ego agent to respond to surrounding agent agent number 2 as there is no interaction expected.

terminate after 8 seconds