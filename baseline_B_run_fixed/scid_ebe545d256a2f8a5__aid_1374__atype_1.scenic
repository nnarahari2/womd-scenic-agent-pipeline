"""Town05 traffic scene reconstructed from one QA JSON file."""
# Source JSON: scid_ebe545d256a2f8a5__aid_1374__atype_1.json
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
    with speed 7,
    with behavior SceneVehicleBehavior(7, ego_trajectory)
require 7.5 <= (distance to intersection) <= 12.5
# Ego motion status from JSON: accelerating.

# Surrounding agent #0: Surrounding agent agent number 0 is a vehicle. Surrounding agent agent number 0's current speed is 1 m/s. Surrounding agent agent number 0 is accelerating. Surrounding agent agent number 0 is 11 meters behind and 3 meters on the left of the ego agent. Surrounding agent agent number 0 is on the same side of the intersection as the ego agent and is 17 meters away from the intersection center. The input does not specify the lane for surrounding agent agent number 0. Surrounding agent agent number 0 is heading towards the intersection. The traffic light for surrounding agent agent number 0 is green 3.8 meters ahead. There is no stop sign mentioned for surrounding agent agent number 0. Yes, surrounding agent agent number 0 is approaching a crosswalk 2 meters ahead. No speed bumps are mentioned for surrounding agent agent number 0.
adversary0_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary0_trajectory = trajectory_for(adversary0_maneuver)
adversary0_spawn = OrientedPoint in adversary0_maneuver.startLane.centerline
adversary0 = Car at adversary0_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 1,
    with behavior SceneVehicleBehavior(1, adversary0_trajectory)
require 0 <= (distance from adversary0 to intersection) <= 3.5
# Agent 0 motion status from JSON: accelerating.

# Surrounding agent #2: Surrounding agent agent number 2 is a vehicle. Surrounding agent agent number 2 is not moving. Surrounding agent agent number 2 is stationary. Surrounding agent agent number 2 is 19 meters behind the ego agent and on the same lane. Surrounding agent agent number 2 is on the same side of the intersection as the ego agent and is 24 meters away from the intersection center. Surrounding agent agent number 2 is heading in the same direction as the ego agent towards the intersection. The traffic light for surrounding agent agent number 2 is green 10.9 meters ahead. There is no stop sign mentioned for surrounding agent agent number 2. Yes, surrounding agent agent number 2 is approaching a crosswalk 3 meters ahead. No speed bumps are mentioned for surrounding agent agent number 2.
adversary2_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary2_trajectory = trajectory_for(adversary2_maneuver)
adversary2_spawn = OrientedPoint in adversary2_maneuver.startLane.centerline
adversary2 = Car at adversary2_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 0,
    with behavior SceneVehicleBehavior(0, adversary2_trajectory)
require 5.5 <= (distance from adversary2 to intersection) <= 10.5
# Agent 2 motion status from JSON: stationary.

# Surrounding agent #3: Surrounding agent agent number 3 is a vehicle. Surrounding agent agent number 3's current speed is 15 m/s. Surrounding agent agent number 3 is moving at a constant speed. Surrounding agent agent number 3 is 25 meters behind and 10 meters on the left of the ego agent. Surrounding agent agent number 3 is on the same side of the intersection as the ego agent and is 31 meters away from the intersection center. Surrounding agent agent number 3 is departing from the intersection. There is no traffic light mentioned for surrounding agent agent number 3. There is no stop sign mentioned for surrounding agent agent number 3. There is no crosswalk mentioned for surrounding agent agent number 3. No speed bumps are mentioned for surrounding agent agent number 3.
adversary3_maneuver = select_maneuver(incoming_lanes('south'), ManeuverType.STRAIGHT)
adversary3_trajectory = trajectory_for(adversary3_maneuver)
adversary3_spawn = OrientedPoint in adversary3_maneuver.startLane.centerline
adversary3 = Car at adversary3_spawn,
    with blueprint VEHICLE_BLUEPRINT,
    with speed 15,
    with behavior SceneVehicleBehavior(15, adversary3_trajectory)
require 12.5 <= (distance from adversary3 to intersection) <= 17.5
# Agent 3 motion status from JSON: constant speed.

# Interaction: Surrounding agent agent number 0 will yield to the ego agent as they are both approaching the intersection with green traffic lights, but the ego agent is closer to the intersection center and is actively turning left.
# Interaction: Surrounding agent agent number 2 will yield to the ego agent because they are both on the same lane and the ego agent is ahead, indicating that surrounding agent agent number 2 will follow the ego agent.
# Interaction: Surrounding agent agent number 3 will have no interaction with the ego agent as it is departing from the intersection and is on a different path.
# Interaction: The ego agent intends to complete its left turn and exit the intersection. It will continue to accelerate as the traffic light is green and there are no stop signs or speed bumps affecting its movement. Surrounding agent agent number 0 will yield to the ego agent, and surrounding agent agent number 2 will follow the ego agent. Surrounding agent agent number 3 is not interacting with the ego agent as it is departing from the intersection on a different path.

terminate after 8 seconds