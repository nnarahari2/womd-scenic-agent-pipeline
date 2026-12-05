# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_14df71e47414599c__aid_3101__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 2 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 24 meters in front of and 9 meters to the left of the ego agent. Surrounding agent #0 is in the intersection. The input does not specify the lane for surrounding agent #0. Surrounding agent #0 is heading the opposite direction as the ego agent. Surrounding agent #0 is heading the opposite direction as the ego agent. The input does not provide traffic light status for surrounding agent #0. Yes, surrounding agent #0 is at a stop sign. Yes, surrounding agent #0 is approaching a crosswalk 1 meter ahead. No, there is no speed bump mentioned for surrounding agent #0.
adversary0 = new Car at Vector(0, 9, 0)
    facing 3.142
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 1 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 8 meters behind the ego agent. Surrounding agent #1 is heading towards the intersection and is on the same side as the ego agent. Surrounding agent #1 is on the same lane as the ego agent. Surrounding agent #1 is heading in the same direction as the ego agent. Surrounding agent #1 is heading in the same direction as the ego agent. The traffic light for surrounding agent #1 is red. The input does not provide stop sign information for surrounding agent #1. Yes, surrounding agent #1 is approaching a crosswalk 3 meters ahead. No, there is no speed bump mentioned for surrounding agent #1.
adversary1 = new Car at Vector(-8, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 1 m/s. Surrounding agent #3 is accelerating. Surrounding agent #3 is 10 meters to the right and 1 meter behind the ego agent. Surrounding agent #3 is heading towards the intersection and is on the same side as the ego agent. The input does not specify the lane for surrounding agent #3. Surrounding agent #3 is heading in the same direction as the ego agent. Surrounding agent #3 is heading in the same direction as the ego agent. The traffic light for surrounding agent #3 is red. The input does not provide stop sign information for surrounding agent #3. Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead. No, there is no speed bump mentioned for surrounding agent #3.
adversary3 = new Car at Vector(-1, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

