"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_74fa302963ca30b3__aid_40__atype_1.json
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
    with speed 11,
    with behavior SceneVehicleBehavior(11, ego_trajectory)
require 2.5 <= (distance to intersection) <= 7.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is stationary. Surrounding agent agent number 0 is 22 meters in front of and 13 meters to the right of the ego agent. Surrounding agent agent number 0 is 19 meters away from the intersection center. Surrounding agent agent number 0 is heading towards the intersection. Yes, surrounding agent agent number 0 is approaching a crosswalk 1 meter ahead.
agent_0_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
agent_0_trajectory = trajectory_for(agent_0_maneuver)
agent_0_spawn = new OrientedPoint in agent_0_maneuver.startLane.centerline
agent_0 = new Car at agent_0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, agent_0_trajectory)
require 0.5 <= (distance from agent_0 to intersection) <= 5.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 2 m/s. Surrounding agent agent number 1 is moving at a constant speed. Surrounding agent agent number 1 is 32 meters in front of and 4 meters to the left of the ego agent. Surrounding agent agent number 1 is 19 meters away from the intersection center. Surrounding agent agent number 1 is heading towards the intersection. Yes, surrounding agent agent number 1 is approaching a crosswalk 2 meters ahead.
agent_1_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
agent_1_trajectory = trajectory_for(agent_1_maneuver)
agent_1_spawn = new OrientedPoint in agent_1_maneuver.startLane.centerline
agent_1 = new Car at agent_1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, agent_1_trajectory)
require 0.5 <= (distance from agent_1 to intersection) <= 5.5
# Agent 1 motion status from JSON: constant speed.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2's current speed is 7 m/s. Surrounding agent agent number 2 is decelerating. Surrounding agent agent number 2 is 47 meters in front of and 4 meters to the left of the ego agent. Surrounding agent agent number 2 is 34 meters away from the intersection center. Surrounding agent agent number 2 is heading towards the intersection. Yes, surrounding agent agent number 2 is approaching a crosswalk 4 meters ahead.
agent_2_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
agent_2_trajectory = trajectory_for(agent_2_maneuver)
agent_2_spawn = new OrientedPoint in agent_2_maneuver.startLane.centerline
agent_2 = new Car at agent_2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, agent_2_trajectory)
require 15.5 <= (distance from agent_2 to intersection) <= 20.5
# Agent 2 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because the traffic light is red for the ego agent, indicating that the ego agent must stop, and surrounding agent agent number 0 is not moving and is on the right side of the intersection.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent as they are both approaching the intersection from opposite sides, and the ego agent is required to stop due to the red traffic light.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent because they are both approaching the intersection from opposite sides, and the ego agent is required to stop due to the red traffic light.
# Interaction: The ego agent intends to stop at the red traffic light and wait for it to turn green before proceeding through the intersection. It will yield to surrounding agents agent number 0, agent number 1, and agent number 2 who are also approaching the intersection. Therefore, the ego agent's intention is to comply with the traffic signal and ensure safe passage through the intersection.

terminate after 8 seconds