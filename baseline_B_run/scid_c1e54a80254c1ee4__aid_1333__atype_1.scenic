"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_c1e54a80254c1ee4__aid_1333__atype_1.json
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
    with speed 8,
    with behavior SceneVehicleBehavior(8, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is 20 meters in front of the ego agent, 9 meters to the left, heading towards the intersection, and at the opposite side of the intersection, 8 meters away from the intersection center. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. No, there is no mention of a traffic light influencing surrounding agent agent number 0. No, there is no mention of a stop sign for surrounding agent agent number 0. Surrounding agent agent number 0 is approaching a crosswalk 4 meters ahead. No, there is no mention of a speed bump affecting surrounding agent agent number 0.
agent_0_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_0_trajectory)
require 0 <= (distance from agent_0 to intersection) <= 2.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is 14 meters in front of the ego agent, 10 meters to the right, on the right of the intersection, and 19 meters away from the intersection center. Surrounding agent agent number 2 is heading left of the ego agent. No, there is no mention of a traffic light influencing surrounding agent agent number 2. No, there is no mention of a stop sign for surrounding agent agent number 2. Surrounding agent agent number 2 is approaching a crosswalk 1 meter ahead. No, there is no mention of a speed bump affecting surrounding agent agent number 2.
agent_2_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
agent_2_trajectory = trajectory_for(agent_2_maneuver)
agent_2_spawn = new OrientedPoint in agent_2_maneuver.startLane.centerline
agent_2 = new Car at agent_2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_2_trajectory)
require 0.5 <= (distance from agent_2 to intersection) <= 5.5
# Agent 2 motion status from JSON: stationary.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is 16 meters in front of the ego agent, 9 meters to the right, on the right of the intersection, and 18 meters away from the intersection center. Surrounding agent agent number 3 is heading left of the ego agent. No, there is no mention of a traffic light influencing surrounding agent agent number 3. No, there is no mention of a stop sign for surrounding agent agent number 3. Surrounding agent agent number 3 is approaching a crosswalk 2 meters ahead. No, there is no mention of a speed bump affecting surrounding agent agent number 3.
agent_3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
agent_3_trajectory = trajectory_for(agent_3_maneuver)
agent_3_spawn = new OrientedPoint in agent_3_maneuver.startLane.centerline
agent_3 = new Car at agent_3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_3_trajectory)
require 0 <= (distance from agent_3 to intersection) <= 4.5
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is not moving and the ego agent has the right of way with a green traffic light.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent as it is not moving and the ego agent is exiting the intersection with a green traffic light.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent as it is not moving and the ego agent is exiting the intersection with a green traffic light.
# Interaction: The ego agent intends to continue exiting the intersection as it has the right of way with a green traffic light. Surrounding agents agent number 0, agent number 2, and agent number 3 are not moving and will yield to the ego agent, so it does not need to take any specific actions in response to them.

terminate after 8 seconds