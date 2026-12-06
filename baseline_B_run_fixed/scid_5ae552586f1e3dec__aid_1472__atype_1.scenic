"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_5ae552586f1e3dec__aid_1472__atype_1.json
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
ego_maneuver = select_maneuver(south_lanes, ManeuverType.U_TURN)
ego_trajectory = trajectory_for(ego_maneuver)
ego_spawn = OrientedPoint in ego_maneuver.startLane.centerline
ego = Car at ego_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 8,
    with behavior SceneVehicleBehavior(8, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 6 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is departing from the intersection and is on the left of the intersection. Surrounding agent agent number 0 is 15 meters away from the intersection center. The traffic light for surrounding agent agent number 0 is showing a green arrow.
adversary0_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 6,
    with behavior SceneVehicleBehavior(6, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. The current speed of surrounding agent agent number 1 is 7 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is heading towards the intersection and is at the opposite side of the intersection. Surrounding agent agent number 1 is 29 meters away from the intersection center.
adversary1_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 7,
    with behavior SceneVehicleBehavior(7, adversary1_trajectory)
require 10.5 <= (distance from adversary1 to intersection) <= 15.5
# Agent 1 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will have no interaction with the ego agent as they are both departing from the intersection and the traffic light is green for both, indicating they can proceed without conflict.
# Interaction: The ego agent will yield to surrounding agent agent number 1 because the ego agent is making a U-turn and surrounding agent agent number 1 is heading towards the intersection from the opposite side, which means the ego agent should give way to oncoming traffic.
# Interaction: The ego agent intends to complete its U-turn and exit the intersection, following the green arrow traffic light which allows it to proceed with the maneuver. It will yield to surrounding agent agent number 1 who is approaching the intersection from the opposite side.

terminate after 8 seconds