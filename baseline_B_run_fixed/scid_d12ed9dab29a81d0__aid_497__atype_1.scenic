"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_d12ed9dab29a81d0__aid_497__atype_1.json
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
    with speed 18,
    with behavior SceneVehicleBehavior(18, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: constant speed.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 18 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is 20 meters behind the ego agent. Surrounding agent agent number 0 is on the left of the intersection. Surrounding agent agent number 0 is heading towards the intersection.
adversary0_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 18,
    with behavior SceneVehicleBehavior(18, adversary0_trajectory)
require 11 <= (distance from adversary0 to intersection) <= 16
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2's current speed is 13 m/s. Surrounding agent agent number 2 is moving at a constant speed. Surrounding agent agent number 2 is 29 meters in front of the ego agent. Surrounding agent agent number 2 is on the right of the intersection. Surrounding agent agent number 2 is heading towards the intersection.
adversary2_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 13,
    with behavior SceneVehicleBehavior(13, adversary2_trajectory)
require 0 <= (distance from adversary2 to intersection) <= 2.5
# Agent 2 motion status from JSON: constant speed.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 14 m/s. Surrounding agent agent number 3 is accelerating. Surrounding agent agent number 3 is 41 meters in front of the ego agent. Surrounding agent agent number 3 is on the right of the intersection. Surrounding agent agent number 3 is heading towards the intersection.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 14,
    with behavior SceneVehicleBehavior(14, adversary3_trajectory)
require 0 <= (distance from adversary3 to intersection) <= 2.5
# Agent 3 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 0 will follow the ego agent as they are both on the same lane and heading in the same direction at a constant speed.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 2 as they are heading in opposite directions and the ego agent is exiting the intersection while surrounding agent agent number 2 is approaching it.
# Interaction: Surrounding agent agent number 3 will have no interaction with the ego agent as they are heading in opposite directions and the ego agent is exiting the intersection while surrounding agent agent number 3 is approaching it.
# Interaction: The ego agent intends to continue exiting the intersection at a constant speed since there are no stop signs affecting its movement and no interactions requiring it to yield or change its course.

terminate after 8 seconds