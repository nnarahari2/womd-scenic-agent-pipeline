"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_7f43171aded51651__aid_1254__atype_1.json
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

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Its current speed is 3 m/s. It is moving at a constant speed. It is 23 meters in front of the ego agent and on the same lane. It is heading towards the intersection and is at the opposite side of the intersection, 11 meters away from the intersection center.
adversary0_maneuver = select_maneuver(incoming_lanes('north'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 3,
    with behavior SceneVehicleBehavior(3, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 2.5
# Agent 0 motion status from JSON: constant speed.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. It is not moving. It is 19 meters behind the ego agent and 4 meters on the left of the ego agent. It is on the same side of the intersection as the ego agent and is 31 meters away from the intersection center.
adversary2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary2_trajectory)
require 12.5 <= (distance from adversary2 to intersection) <= 17.5
# Agent 2 motion status from JSON: stationary.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent because they are both at the intersection, but the ego agent is already inside the intersection and turning right while surrounding agent agent number 0 is approaching the intersection.
# Interaction: There will be no interaction between the ego agent and surrounding agent agent number 2 as surrounding agent agent number 2 is not moving and is located on a different path, not affecting the ego agent's right turn.
# Interaction: The ego agent intends to complete its right turn while exiting the intersection. It will also navigate over the speed bumps that it is approaching. Since surrounding agent agent number 0 is yielding and surrounding agent agent number 2 is stationary and not in the path of the ego agent, the ego agent will proceed with its intended right turn without the need to respond to these agents.

terminate after 8 seconds