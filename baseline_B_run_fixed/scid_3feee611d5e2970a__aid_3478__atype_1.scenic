"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_3feee611d5e2970a__aid_3478__atype_1.json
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
    with speed 11,
    with behavior SceneVehicleBehavior(11, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. The current speed of surrounding agent agent number 0 is 2 m/s. Surrounding agent agent number 0 is decelerating. Surrounding agent agent number 0 is 17 meters on the right and 5 meters behind the ego agent. Surrounding agent agent number 0 is on the right of the intersection and 16 meters away from the intersection center. The input does not specify the lane of surrounding agent agent number 0. Surrounding agent agent number 0 is heading towards the intersection. Surrounding agent agent number 0 is heading left of the ego agent. Yes, surrounding agent agent number 0 is approaching a stop sign. The stop sign for surrounding agent agent number 0 is 3 meters ahead of it. Yes, surrounding agent agent number 0 is approaching a crosswalk. The crosswalk for surrounding agent agent number 0 is 2 meters ahead of it. No, there is no mention of a speed bump for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('east'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: decelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. The current speed of surrounding agent agent number 2 is 8 m/s. Surrounding agent agent number 2 is decelerating. Surrounding agent agent number 2 is 28 meters in front and 18 meters on the right of the ego agent. Surrounding agent agent number 2 is at the opposite side of the intersection and 30 meters away from the intersection center. The input does not specify the lane of surrounding agent agent number 2. Surrounding agent agent number 2 is heading towards the intersection. Surrounding agent agent number 2 is heading left of the ego agent. Yes, surrounding agent agent number 2 is approaching a stop sign. The stop sign for surrounding agent agent number 2 is 16 meters ahead of it. Yes, surrounding agent agent number 2 is approaching a crosswalk. The crosswalk for surrounding agent agent number 2 is 4 meters ahead of it. No, there is no mention of a speed bump for surrounding agent agent number 2.
adversary2_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 8,
    with behavior SceneVehicleBehavior(8, adversary2_trajectory)
require 11.5 <= (distance from adversary2 to intersection) <= 16.5
# Agent 2 motion status from JSON: decelerating.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because they are both at the intersection with stop signs, but the ego agent is already in the intersection and exiting, while surrounding agent agent number 0 is still approaching.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent as they are both approaching the intersection with stop signs, but the ego agent is already in the intersection and exiting, while surrounding agent agent number 2 is still approaching.
# Interaction: The ego agent intends to complete its left turn and exit the intersection. It is currently at a stop sign but since it is accelerating and exiting the intersection, it implies that it has already stopped and is now proceeding. Surrounding agents agent number 0 and agent number 2 will yield to the ego agent as they are both approaching the intersection with stop signs and are not yet in the intersection. Therefore, the ego agent will continue its left turn and exit the intersection without needing to yield further.

terminate after 8 seconds