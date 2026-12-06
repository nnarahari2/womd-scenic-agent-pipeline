"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_74fbdcf971f2ff9c__aid_2503__atype_1.json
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
    with speed 8,
    with behavior SceneVehicleBehavior(8, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 17 m/s. Surrounding agent agent number 0 is accelerating. Surrounding agent agent number 0 is 56 meters on the right and 18 meters in front of the ego agent. Surrounding agent agent number 0 is on the right of the intersection and 59 meters away from the intersection center. Surrounding agent agent number 0 is heading left of the ego agent.
adversary0_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 17,
    with behavior SceneVehicleBehavior(17, adversary0_trajectory)
require 40.5 <= (distance from adversary0 to intersection) <= 45.5
# Agent 0 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because the ego agent is already in the intersection and has the right of way, while surrounding agent agent number 0 is approaching the intersection.
# Interaction: The ego agent intends to complete its right turn and exit the intersection. It will slow down for the speed bump ahead. Since surrounding agent agent number 0 is approaching the intersection and the ego agent is already within it, the ego agent has the right of way and expects surrounding agent agent number 0 to yield.

terminate after 8 seconds