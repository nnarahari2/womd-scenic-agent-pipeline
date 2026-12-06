"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_cdcf19e4ba545190__aid_1685__atype_1.json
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
ego_spawn = OrientedPoint in ego_maneuver.startLane.centerline
ego = Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 3,
    with behavior SceneVehicleBehavior(3, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Its current speed is 9 m/s. It is moving at a constant speed. It is 23 meters on the left and 12 meters in front of the ego agent. It is in the intersection. It is heading left of the ego agent.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 9,
    with behavior SceneVehicleBehavior(9, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Its current speed is 1 m/s. It is decelerating. It is 10 meters behind the ego agent. It is heading towards the intersection on the same side as the ego agent. It is heading in the same direction as the ego agent. Yes, it is approaching a stop sign 15 meters ahead.
adversary1_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary1_trajectory)
require 9.5 <= (distance from adversary1 to intersection) <= 14.5
# Agent 1 motion status from JSON: decelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Its current speed is 12 m/s. It is decelerating. It is 24 meters on the right and 18 meters in front of the ego agent. It is heading towards the intersection on the same side as the ego agent. It is heading left of the ego agent.
adversary2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 12,
    with behavior SceneVehicleBehavior(12, adversary2_trajectory)
require 0 <= (distance from adversary2 to intersection) <= 2.5
# Agent 2 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is on the left of the ego agent and they are both in the intersection, with the ego agent having the right of way due to the stop sign.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent as it is behind the ego agent and approaching a stop sign, indicating that it must stop.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent because it is on the right of the ego agent and they are both heading towards the intersection, with the ego agent having the right of way due to the stop sign.
# Interaction: The ego agent intends to complete its right turn at the intersection. It will yield to surrounding agent agent number 0 who is on its left and has the right of way. It will not need to yield to surrounding agent agent number 1 who is behind it and will stop at the stop sign. Surrounding agent agent number 2, being on the right, will yield to the ego agent. Therefore, the ego agent will proceed with its right turn after yielding to surrounding agent agent number 0.

terminate after 8 seconds