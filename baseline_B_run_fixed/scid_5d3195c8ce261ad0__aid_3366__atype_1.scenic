"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_5d3195c8ce261ad0__aid_3366__atype_1.json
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
    with speed 12,
    with behavior SceneVehicleBehavior(12, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0 is not moving. Surrounding agent agent number 0 is 17 meters in front of the ego agent and 5 meters on the left. Surrounding agent agent number 0 is on the right of the intersection and 10 meters away from the intersection center.
adversary0_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2's current speed is 1 m/s. Surrounding agent agent number 2 is 14 meters behind the ego agent and 5 meters on the right. Surrounding agent agent number 2 is on the same side of the intersection as the ego agent and 29 meters away from the intersection center. Surrounding agent agent number 2 is approaching a stop sign 7 meters ahead.
adversary2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary2_trajectory)
require 10.5 <= (distance from adversary2 to intersection) <= 15.5
# Agent 2 motion status from JSON: not specified.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 17 m/s. Surrounding agent agent number 3 is 16 meters in front of the ego agent and 14 meters on the right. Surrounding agent agent number 3 is on the right of the intersection and 26 meters away from the intersection center. Surrounding agent agent number 3 is moving at a constant speed.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 17,
    with behavior SceneVehicleBehavior(17, adversary3_trajectory)
require 7.5 <= (distance from adversary3 to intersection) <= 12.5
# Agent 3 motion status from JSON: constant speed.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because it is not moving and the ego agent is already in the intersection.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent because it is approaching a stop sign and the ego agent is already in the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 3 as surrounding agent agent number 3 is departing from the intersection and they are not on a collision course.
# Interaction: The ego agent intends to complete its right turn and exit the intersection. It will continue to accelerate as it exits the intersection, and it does not need to yield to surrounding agent agent number 0 or agent number 2 as they are not moving or are approaching a stop sign. Surrounding agent agent number 3 is departing the intersection and does not influence the ego agent's movement.

terminate after 8 seconds