# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_8a770397c6ee33b9__aid_563__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 11
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 12 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 12 meters behind and 3 meters to the right of the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent and 37 meters away from the intersection center. Surrounding agent #0 is heading towards the intersection. The traffic light is green for surrounding agent #0. No, there is no stop sign or speed bump mentioned for surrounding agent #0.
adversary0 = new Car at Vector(0, -3, 0)
    facing 0
    with speed 12
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 1 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 32 meters in front of and 9 meters to the left of the ego agent. Surrounding agent #1 is at the opposite side of the intersection and 8 meters away from the intersection center. Surrounding agent #1 is heading towards the intersection. Yes, surrounding agent #1 is approaching a crosswalk 4 meters ahead.
adversary1 = new Car at Vector(0, 9, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 3 m/s. Surrounding agent #3 is decelerating. Surrounding agent #3 is 26 meters in front of and 19 meters to the right of the ego agent. Surrounding agent #3 is on the right of the intersection and 27 meters away from the intersection center. Surrounding agent #3 is heading towards the intersection. Yes, surrounding agent #3 is approaching a crosswalk 3 meters ahead.
adversary3 = new Car at Vector(0, -19, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

