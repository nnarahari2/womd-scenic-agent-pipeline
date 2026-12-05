# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_7f43171aded51651__aid_1254__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Its current speed is 3 m/s. It is moving at a constant speed. It is 23 meters in front of the ego agent and on the same lane. It is heading towards the intersection and is at the opposite side of the intersection, 11 meters away from the intersection center.
adversary0 = new Car at Vector(23, 0, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. It is not moving. It is 19 meters behind the ego agent and 4 meters on the left of the ego agent. It is on the same side of the intersection as the ego agent and is 31 meters away from the intersection center.
adversary2 = new Car at Vector(-19, 4, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

