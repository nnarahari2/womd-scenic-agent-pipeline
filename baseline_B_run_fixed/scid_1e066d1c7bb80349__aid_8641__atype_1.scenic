"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_1e066d1c7bb80349__aid_8641__atype_1.json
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
    with speed 6,
    with behavior SceneVehicleBehavior(6, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 6 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 19 meters in front of the ego agent and 6 meters on the left. Surrounding agent agent number 0 is 19 meters away from the intersection center. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. Yes, surrounding agent agent number 0 is approaching a crosswalk 2 meters ahead. No, there is no mention of a traffic light affecting surrounding agent agent number 0. No, there is no mention of a stop sign for surrounding agent agent number 0. No, there is no mention of a speed bump for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 6,
    with behavior SceneVehicleBehavior(6, adversary0_trajectory)
require 0.5 <= (distance from adversary0 to intersection) <= 5.5
# Agent 0 motion status from JSON: decelerating.

# Interaction: The ego agent will yield to surrounding agent agent number 0 because they are both in the intersection and the ego agent is turning left while surrounding agent agent number 0 is on the left side of the ego agent, indicating that the ego agent must give way.
# Interaction: The ego agent intends to complete its left turn and exit the intersection. It will yield to surrounding agent agent number 0 who is on the left side and also in the intersection. The green traffic light allows the ego agent to proceed, but caution is required due to the presence of surrounding agent agent number 0.

terminate after 8 seconds