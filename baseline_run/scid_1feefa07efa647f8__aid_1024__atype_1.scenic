# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_1feefa07efa647f8__aid_1024__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 10
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. It is accelerating. It is 11 meters in front of the ego agent and 8 meters on the left. Its current speed is 3 m/s. It is in the intersection and 14 meters away from the ego agent.
adversary0 = new Car at Vector(11, 0, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. It is moving at a constant speed. It is 19 meters in front of the ego agent and 3 meters on the right. Its current speed is 2 m/s. It is heading towards the intersection and is on the right of the intersection.
adversary1 = new Car at Vector(19, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. It is decelerating. It is 18 meters in front of the ego agent and 12 meters on the right. Its current speed is 21 m/s. It is departing from the intersection and is on the right of the intersection.
adversary3 = new Car at Vector(18, 0, 0)
    facing 0
    with speed 21
    with blueprint 'vehicle.lincoln.mkz_2017'

