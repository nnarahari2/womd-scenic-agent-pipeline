"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_1feefa07efa647f8__aid_1024__atype_1.json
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
    with speed 10,
    with behavior SceneVehicleBehavior(10, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. It is accelerating. It is 11 meters in front of the ego agent and 8 meters on the left. Its current speed is 3 m/s. It is in the intersection and 14 meters away from the ego agent.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 3,
    with behavior SceneVehicleBehavior(3, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: accelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. It is moving at a constant speed. It is 19 meters in front of the ego agent and 3 meters on the right. Its current speed is 2 m/s. It is heading towards the intersection and is on the right of the intersection.
adversary1_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: constant speed.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. It is decelerating. It is 18 meters in front of the ego agent and 12 meters on the right. Its current speed is 21 m/s. It is departing from the intersection and is on the right of the intersection.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 21,
    with behavior SceneVehicleBehavior(21, adversary3_trajectory)
require 0 <= (distance from adversary3 to intersection) <= 2.5
# Agent 3 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent as they are both in the intersection, but the ego agent is accelerating and exiting the intersection while surrounding agent agent number 0 is still inside the intersection.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because it is approaching the intersection and the ego agent is already exiting the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 3 as they are both departing from the intersection and there is a significant distance between them.
# Interaction: The ego agent intends to complete its right turn and exit the intersection. It will navigate the speed bump ahead and continue accelerating as it departs from the intersection. It will not need to respond to surrounding agent agent number 1 or agent number 3 as they are yielding or not interacting due to distance.

terminate after 8 seconds