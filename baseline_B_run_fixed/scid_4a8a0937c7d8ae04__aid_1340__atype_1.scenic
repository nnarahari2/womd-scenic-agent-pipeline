"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_4a8a0937c7d8ae04__aid_1340__atype_1.json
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
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. It is not moving. It is 15 meters behind and 9 meters on the left of the ego agent. The traffic light for it is red 7.7 meters ahead. It is approaching a crosswalk 3 meters ahead.
adversary0_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary0_trajectory)
require 11.5 <= (distance from adversary0 to intersection) <= 16.5
# Agent 0 motion status from JSON: stationary.

# Surrounding agent #1: Surrounding agent agent number 1 is a vehicle. Its current speed is 0 meters per second. It is on the same side of the intersection as the ego agent and 26 meters away from the intersection center. It is approaching a crosswalk 1 meter ahead.
adversary1_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary1_trajectory = trajectory_for(adversary1_maneuver)
adversary1_spawn = OrientedPoint in adversary1_maneuver.startLane.centerline
adversary1 = Car at adversary1_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary1_trajectory)
require 7.5 <= (distance from adversary1 to intersection) <= 12.5
# Agent 1 motion status from JSON: not specified.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. It is not moving. It is 19 meters behind and 7 meters on the left of the ego agent. The traffic light for it is red 6.4 meters ahead. It is approaching a crosswalk 3 meters ahead.
adversary3_maneuver = select_maneuver(incoming_lanes('west'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary3_trajectory)
require 11.5 <= (distance from adversary3 to intersection) <= 16.5
# Agent 3 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because the ego agent has a green arrow traffic light while surrounding agent agent number 0 has a red traffic light.
# Interaction: Surrounding agent agent number 1 will yield to the ego agent because the ego agent is already exiting the intersection while surrounding agent agent number 1 is not moving and is on the same side of the intersection.
# Interaction: Surrounding agent agent number 3 will yield to the ego agent because the ego agent is actively exiting the intersection under a green arrow traffic light, while surrounding agent agent number 3 has a red traffic light and is not moving.
# Interaction: The ego agent intends to complete its U-turn and exit the intersection. It will proceed with the maneuver as it has the right of way indicated by the green arrow traffic light, and the surrounding agents agent number 0 and agent number 3 will yield due to their red traffic lights. Surrounding agent agent number 1 is not moving and is on the same side of the intersection, so it will not interfere with the ego agent's intention.

terminate after 8 seconds