"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_9b39b6fa3cf0c121__aid_1240__atype_1.json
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
ego_spawn = OrientedPoint in ego_maneuver.startLane.centerline
ego = Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 8,
    with behavior SceneVehicleBehavior(8, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is 22 meters in front of the ego agent and on the same lane. Surrounding agent agent number 0 is at the opposite side of the intersection. Surrounding agent agent number 0 is heading towards the intersection. No, there is no mention of a traffic light affecting surrounding agent agent number 0. The input does not specify if there is a stop sign near surrounding agent agent number 0. Yes, surrounding agent agent number 0 is approaching a crosswalk. The crosswalk is 1 meter ahead of surrounding agent agent number 0. No, there is no mention of a speed bump in relation to surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is 16 meters on the right of the ego agent and 8 meters in front of it. Surrounding agent agent number 2 is on the right of the intersection. Surrounding agent agent number 2 is heading right of the ego agent. No, there is no mention of a traffic light affecting surrounding agent agent number 2. The input does not specify if there is a stop sign near surrounding agent agent number 2. No, there is no mention of surrounding agent agent number 2 approaching a crosswalk. No, there is no mention of a speed bump in relation to surrounding agent agent number 2.
adversary2_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary2_trajectory)
require 11.5 <= (distance from adversary2 to intersection) <= 16.5
# Agent 2 motion status from JSON: stationary.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is 18 meters on the right of the ego agent and 11 meters in front of it. Surrounding agent agent number 3 is on the right of the intersection. Surrounding agent agent number 3 is heading left of the ego agent. No, there is no mention of a traffic light affecting surrounding agent agent number 3. The input does not specify if there is a stop sign near surrounding agent agent number 3. Yes, surrounding agent agent number 3 is approaching a crosswalk. The crosswalk is 3 meters ahead of surrounding agent agent number 3. No, there is no mention of a speed bump in relation to surrounding agent agent number 3.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary3_trajectory)
require 11.5 <= (distance from adversary3 to intersection) <= 16.5
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is not moving and is positioned at the opposite side of the intersection while the ego agent is actively exiting the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 2 as surrounding agent agent number 2 is not moving and is positioned on the right side of the intersection, away from the path of the ego agent.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 3 as surrounding agent agent number 3 is not moving and is positioned on the right side of the intersection, away from the path of the ego agent.
# Interaction: The ego agent intends to complete its left turn and exit the intersection. It is currently accelerating and there is no mention of other agents or traffic controls that would alter its intention. Therefore, the ego agent will proceed with its left turn.

terminate after 8 seconds