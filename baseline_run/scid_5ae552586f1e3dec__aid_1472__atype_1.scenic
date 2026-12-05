# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_5ae552586f1e3dec__aid_1472__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: U-turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(15, 0, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 6 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is departing from the intersection and is on the left of the intersection. Surrounding agent #0 is 15 meters away from the intersection center. The traffic light for surrounding agent #0 is showing a green arrow.
adversary0 = new Car at Vector(35, 0, 0)
    facing 0
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. The current speed of surrounding agent #1 is 7 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is heading towards the intersection and is at the opposite side of the intersection. Surrounding agent #1 is 29 meters away from the intersection center.
adversary1 = new Car at Vector(29, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

