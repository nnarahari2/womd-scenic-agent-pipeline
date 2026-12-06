"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_960107fbbe1a9144__aid_3201__atype_1.json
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
    with speed 4,
    with behavior SceneVehicleBehavior(4, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: decelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The speed of surrounding agent agent number 0 is 19 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is 4 meters on the right and 2 meters behind the ego agent. Surrounding agent agent number 0 is heading towards the intersection on the same side as the ego agent. The lane position of surrounding agent agent number 0 is not specified.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 19,
    with behavior SceneVehicleBehavior(19, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. The speed of surrounding agent agent number 1 is 1 m/s. Surrounding agent agent number 1 is moving at a constant speed. Surrounding agent agent number 1 is 39 meters in front and 16 meters on the left of the ego agent. Surrounding agent agent number 1 is heading towards the intersection on the left of the intersection. The lane position of surrounding agent agent number 1 is not specified. Yes, surrounding agent agent number 1 is at a stop sign.
adversary1_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary1_trajectory)
require 11.5 <= (distance from adversary1 to intersection) <= 16.5
# Agent 1 motion status from JSON: constant speed.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is stationary. Surrounding agent agent number 3 is 22 meters in front and 19 meters on the right of the ego agent. Surrounding agent agent number 3 is departing from the intersection on the right of the intersection. The lane position of surrounding agent agent number 3 is not specified.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary3_trajectory)
require 0 <= (distance from adversary3 to intersection) <= 2.5
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will overtake the ego agent as it is moving faster and is currently behind the ego agent.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because it is at a stop sign and the ego agent is not.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 3 as surrounding agent agent number 3 is stationary and not in the path of the ego agent.
# Interaction: The ego agent intends to continue exiting the intersection. It will not be affected by the stop sign as there is none on its side. Surrounding agent agent number 0 will overtake it, and surrounding agent agent number 1 will yield to it due to the stop sign. Surrounding agent agent number 3 is stationary and will not interact with the ego agent. Therefore, the ego agent will proceed straight through the intersection.

terminate after 8 seconds