"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_14df71e47414599c__aid_3101__atype_1.json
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
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 2.5 <= (distance to intersection) <= 7.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 2 m/s. Surrounding agent agent number 0 is accelerating. Surrounding agent agent number 0 is 24 meters in front of and 9 meters to the left of the ego agent. Surrounding agent agent number 0 is in the intersection. The input does not specify the lane for surrounding agent agent number 0. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. The input does not provide traffic light status for surrounding agent agent number 0. Yes, surrounding agent agent number 0 is at a stop sign. Yes, surrounding agent agent number 0 is approaching a crosswalk 1 meter ahead. No, there is no speed bump mentioned for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: accelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 1 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is 8 meters behind the ego agent. Surrounding agent agent number 1 is heading towards the intersection and is on the same side as the ego agent. Surrounding agent agent number 1 is on the same lane as the ego agent. Surrounding agent agent number 1 is heading in the same direction as the ego agent. Surrounding agent agent number 1 is heading in the same direction as the ego agent. The traffic light for surrounding agent agent number 1 is red. The input does not provide stop sign information for surrounding agent agent number 1. Yes, surrounding agent agent number 1 is approaching a crosswalk 3 meters ahead. No, there is no speed bump mentioned for surrounding agent agent number 1.
adversary1_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary1_trajectory)
require 2.5 <= (distance from adversary1 to intersection) <= 7.5
# Agent 1 motion status from JSON: decelerating.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 1 m/s. Surrounding agent agent number 3 is accelerating. Surrounding agent agent number 3 is 10 meters to the right and 1 meter behind the ego agent. Surrounding agent agent number 3 is heading towards the intersection and is on the same side as the ego agent. The input does not specify the lane for surrounding agent agent number 3. Surrounding agent agent number 3 is heading in the same direction as the ego agent. Surrounding agent agent number 3 is heading in the same direction as the ego agent. The traffic light for surrounding agent agent number 3 is red. The input does not provide stop sign information for surrounding agent agent number 3. Yes, surrounding agent agent number 3 is approaching a crosswalk 2 meters ahead. No, there is no speed bump mentioned for surrounding agent agent number 3.
adversary3_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary3_trajectory)
require 0 <= (distance from adversary3 to intersection) <= 2.5
# Agent 3 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is at a stop sign and the ego agent is already in the intersection.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent as they are both approaching the intersection but surrounding agent agent number 1 is behind the ego agent and the traffic light is red for it.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent because they are both approaching the intersection but the traffic light is red for surrounding agent agent number 3 and it is behind the ego agent.
# Interaction: The ego agent intends to continue exiting the intersection despite the red traffic light, as it is already in the intersection. It will proceed straight, and the surrounding agents will yield due to their respective traffic controls and positions relative to the ego agent.

terminate after 8 seconds