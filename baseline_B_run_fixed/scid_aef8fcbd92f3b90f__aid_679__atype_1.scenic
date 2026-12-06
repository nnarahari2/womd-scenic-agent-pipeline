"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_aef8fcbd92f3b90f__aid_679__atype_1.json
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
    with speed 9,
    with behavior SceneVehicleBehavior(9, ego_trajectory)
require 0 <= (distance to intersection) <= 4
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 2 m/s. Surrounding agent agent number 0 is moving at a constant speed. Surrounding agent agent number 0 is 25 meters in front of the ego agent and 4 meters to the left. Surrounding agent agent number 0 is at the opposite side of the intersection. The input does not specify the lane of surrounding agent agent number 0. Surrounding agent agent number 0 is heading towards the intersection. Surrounding agent agent number 0 is heading the opposite direction as the ego agent. The status of the traffic light for surrounding agent agent number 0 is not mentioned. There is no stop sign mentioned for surrounding agent agent number 0. There is no mention of surrounding agent agent number 0 approaching a crosswalk. There is no mention of surrounding agent agent number 0 approaching a speed bump.
adversary0_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Surrounding agent agent number 1's current speed is 2 m/s. Surrounding agent agent number 1 is accelerating. Surrounding agent agent number 1 is 38 meters in front of the ego agent and 4 meters to the left. Surrounding agent agent number 1 is at the opposite side of the intersection. The input does not specify the lane of surrounding agent agent number 1. Surrounding agent agent number 1 is heading towards the intersection. Surrounding agent agent number 1 is heading the opposite direction as the ego agent. The status of the traffic light for surrounding agent agent number 1 is not mentioned. There is no stop sign mentioned for surrounding agent agent number 1. There is no mention of surrounding agent agent number 1 approaching a crosswalk. There is no mention of surrounding agent agent number 1 approaching a speed bump.
adversary1_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 2,
    with behavior SceneVehicleBehavior(2, adversary1_trajectory)
require 0 <= (distance from adversary1 to intersection) <= 2.5
# Agent 1 motion status from JSON: accelerating.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3 is not moving. Surrounding agent agent number 3 is stationary. Surrounding agent agent number 3 is 14 meters to the right and 11 meters behind the ego agent. Surrounding agent agent number 3 is on the same side of the intersection as the ego agent. The input does not specify the lane of surrounding agent agent number 3. Surrounding agent agent number 3 is heading right of the ego agent. Surrounding agent agent number 3 is heading right of the ego agent. The status of the traffic light for surrounding agent agent number 3 is not mentioned. There is no stop sign mentioned for surrounding agent agent number 3. There is no mention of surrounding agent agent number 3 approaching a crosswalk. There is no mention of surrounding agent agent number 3 approaching a speed bump.
adversary3_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary3_trajectory)
require 2 <= (distance from adversary3 to intersection) <= 7
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because they are both in the intersection, but the ego agent has a red traffic light, indicating it should not be moving, while surrounding agent agent number 0 is moving at a constant speed.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because they are both approaching the intersection, but the ego agent has a red traffic light, indicating it should not be moving, while surrounding agent agent number 1 is accelerating towards the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 3 as surrounding agent agent number 3 is not moving and is positioned on a different side of the intersection.
# Interaction: The ego agent intends to exit the intersection while turning right. It will yield to surrounding agents agent number 0 and agent number 1 due to the red traffic light, indicating that it should stop or be stopping. Surrounding agent agent number 3 is stationary and not in the path of the ego agent, so no response is needed for this agent. Therefore, the ego agent will likely stop due to the red light and wait for it to turn green before completing its right turn and exiting the intersection.

terminate after 8 seconds