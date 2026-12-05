# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_aef8fcbd92f3b90f__aid_679__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 2 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 25 meters in front of the ego agent and 4 meters to the left. Surrounding agent #0 is at the opposite side of the intersection. The input does not specify the lane of surrounding agent #0. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading the opposite direction as the ego agent. The status of the traffic light for surrounding agent #0 is not mentioned. There is no stop sign mentioned for surrounding agent #0. There is no mention of surrounding agent #0 approaching a crosswalk. There is no mention of surrounding agent #0 approaching a speed bump.
adversary0 = new Car at Vector(25, 0, 0)
    facing 3.142
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 2 m/s. Surrounding agent #1 is accelerating. Surrounding agent #1 is 38 meters in front of the ego agent and 4 meters to the left. Surrounding agent #1 is at the opposite side of the intersection. The input does not specify the lane of surrounding agent #1. Surrounding agent #1 is heading towards the intersection. Surrounding agent #1 is heading the opposite direction as the ego agent. The status of the traffic light for surrounding agent #1 is not mentioned. There is no stop sign mentioned for surrounding agent #1. There is no mention of surrounding agent #1 approaching a crosswalk. There is no mention of surrounding agent #1 approaching a speed bump.
adversary1 = new Car at Vector(38, 0, 0)
    facing 3.142
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is stationary. Surrounding agent #3 is 14 meters to the right and 11 meters behind the ego agent. Surrounding agent #3 is on the same side of the intersection as the ego agent. The input does not specify the lane of surrounding agent #3. Surrounding agent #3 is heading right of the ego agent. Surrounding agent #3 is heading right of the ego agent. The status of the traffic light for surrounding agent #3 is not mentioned. There is no stop sign mentioned for surrounding agent #3. There is no mention of surrounding agent #3 approaching a crosswalk. There is no mention of surrounding agent #3 approaching a speed bump.
adversary3 = new Car at Vector(-11, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

