"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_28d07a575c984ddf__aid_2837__atype_1.json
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
    with speed 9,
    with behavior SceneVehicleBehavior(9, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 6 m/s. Surrounding agent agent number 1 is accelerating. Surrounding agent agent number 1 is 17 meters on the left and 5 meters behind the ego agent. Surrounding agent agent number 1 is on the right of the intersection.
adversary1_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 6,
    with behavior SceneVehicleBehavior(6, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: accelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2's current speed is 17 m/s. Surrounding agent agent number 2 is moving at a constant speed. Surrounding agent agent number 2 is 18 meters on the right and 17 meters behind the ego agent. Surrounding agent agent number 2 is on the left of the intersection. The traffic light for surrounding agent agent number 2 is green.
adversary2_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 17,
    with behavior SceneVehicleBehavior(17, adversary2_trajectory)
require 8 <= (distance from adversary2 to intersection) <= 13
# Agent 2 motion status from JSON: constant speed.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 18 m/s. Surrounding agent agent number 3 is accelerating. Surrounding agent agent number 3 is 28 meters on the right and 12 meters behind the ego agent. Surrounding agent agent number 3 is on the left of the intersection.
adversary3_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 18,
    with behavior SceneVehicleBehavior(18, adversary3_trajectory)
require 3 <= (distance from adversary3 to intersection) <= 8
# Agent 3 motion status from JSON: accelerating.

# Interaction: Surrounding agent agent number 1 will have no interaction with the ego agent as they are both departing from the intersection and there is no conflict in their paths.
# Interaction: Surrounding agent agent number 2 will have no interaction with the ego agent as they are both departing from the intersection and there is no conflict in their paths.
# Interaction: Surrounding agent agent number 3 will have no interaction with the ego agent as they are both departing from the intersection and there is no conflict in their paths.
# Interaction: The ego agent intends to continue exiting the intersection as it is already in the process of turning left and the traffic light is green, which allows it to proceed without yielding to other agents.

terminate after 8 seconds