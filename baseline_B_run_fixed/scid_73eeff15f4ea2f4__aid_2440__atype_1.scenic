"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_73eeff15f4ea2f4__aid_2440__atype_1.json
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
    with speed 11,
    with behavior SceneVehicleBehavior(11, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The speed of surrounding agent agent number 0 is 2 m/s. Surrounding agent agent number 0 is accelerating. Surrounding agent agent number 0 is 12 meters behind the ego agent and on the same lane. Surrounding agent agent number 0 is heading towards the intersection and is on the same side as the ego agent. Surrounding agent agent number 0 is on the same lane as the ego agent. Surrounding agent agent number 0 is heading towards the intersection. Surrounding agent agent number 0 is heading in the same direction as the ego agent. The input does not mention a traffic light for surrounding agent agent number 0. Yes, surrounding agent agent number 0 is approaching a stop sign. Surrounding agent agent number 0 is approaching a crosswalk 3 meters ahead. No, there is no speed bump mentioned for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary0_trajectory)
require 3 <= (distance from adversary0 to intersection) <= 8
# Agent 0 motion status from JSON: accelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. The speed of surrounding agent agent number 1 is 7 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is 20 meters on the left and 10 meters in front of the ego agent. Surrounding agent agent number 1 is heading towards the intersection and is on the left of the intersection. The input does not specify the lane position of surrounding agent agent number 1. Surrounding agent agent number 1 is heading towards the intersection. Surrounding agent agent number 1 is heading right of the ego agent. The input does not mention a traffic light for surrounding agent agent number 1. Yes, surrounding agent agent number 1 is approaching a stop sign. Surrounding agent agent number 1 is approaching a crosswalk 4 meters ahead. No, there is no speed bump mentioned for surrounding agent agent number 1.
adversary1_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will follow the ego agent as they are both on the same lane and heading towards the intersection, with surrounding agent agent number 0 behind the ego agent.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because they are both approaching the intersection, and surrounding agent agent number 1 is decelerating while the ego agent is accelerating and already in the intersection.
# Interaction: The ego agent intends to continue exiting the intersection. It will proceed straight as it is already in the intersection and accelerating. Surrounding agent agent number 0 will follow behind, and surrounding agent agent number 1 will yield as it is decelerating and not yet in the intersection.

terminate after 8 seconds