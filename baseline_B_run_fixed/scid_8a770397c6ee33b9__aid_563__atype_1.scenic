"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_8a770397c6ee33b9__aid_563__atype_1.json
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
require 13.5 <= (distance to intersection) <= 18.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 12 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 12 meters behind and 3 meters to the right of the ego agent. Surrounding agent agent number 0 is on the same side of the intersection as the ego agent and 37 meters away from the intersection center. Surrounding agent agent number 0 is heading towards the intersection. The traffic light is green for surrounding agent agent number 0. No, there is no stop sign or speed bump mentioned for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 12,
    with behavior SceneVehicleBehavior(12, adversary0_trajectory)
require 18.5 <= (distance from adversary0 to intersection) <= 23.5
# Agent 0 motion status from JSON: decelerating.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 1 m/s. Surrounding agent agent number 1 is decelerating. Surrounding agent agent number 1 is 32 meters in front of and 9 meters to the left of the ego agent. Surrounding agent agent number 1 is at the opposite side of the intersection and 8 meters away from the intersection center. Surrounding agent agent number 1 is heading towards the intersection. Yes, surrounding agent agent number 1 is approaching a crosswalk 4 meters ahead.
adversary1_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: decelerating.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 3 m/s. Surrounding agent agent number 3 is decelerating. Surrounding agent agent number 3 is 26 meters in front of and 19 meters to the right of the ego agent. Surrounding agent agent number 3 is on the right of the intersection and 27 meters away from the intersection center. Surrounding agent agent number 3 is heading towards the intersection. Yes, surrounding agent agent number 3 is approaching a crosswalk 3 meters ahead.
adversary3_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 3,
    with behavior SceneVehicleBehavior(3, adversary3_trajectory)
require 8.5 <= (distance from adversary3 to intersection) <= 13.5
# Agent 3 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will follow the ego agent as they are both heading in the same direction and the traffic light is green for both.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because the ego agent is already exiting the intersection while surrounding agent agent number 1 is still approaching it.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent as the ego agent is exiting the intersection and surrounding agent agent number 3 is still approaching it.
# Interaction: The ego agent intends to continue exiting the intersection as it has the right of way with a green traffic light and no stop sign or speed bump to consider. Surrounding agents agent number 0, agent number 1, and agent number 3 will yield to the ego agent as they are either following or still approaching the intersection while the ego agent is already exiting it.

terminate after 8 seconds