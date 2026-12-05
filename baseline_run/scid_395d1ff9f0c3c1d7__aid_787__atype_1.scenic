# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_395d1ff9f0c3c1d7__aid_787__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 11
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 18 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 15 meters in front of the ego agent and 7 meters on the right. Surrounding agent #0 is departing from the intersection and is on the right of the intersection.
adversary0 = new Car at Vector(15, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 9 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 25 meters in front of the ego agent and 18 meters on the right. Surrounding agent #1 is heading towards the intersection and is on the right of the intersection.
adversary1 = new Car at Vector(25, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

