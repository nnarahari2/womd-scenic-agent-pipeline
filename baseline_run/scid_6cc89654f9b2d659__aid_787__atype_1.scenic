# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_6cc89654f9b2d659__aid_787__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Its current speed is 5 m/s. It is decelerating. It is 22 meters in front of the ego agent and 8 meters on the right. It is on the right of the intersection and 19 meters away from the intersection center. It is heading left of the ego agent.
adversary0 = new Car at Vector(22, 0, 0)
    facing 0
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Its current speed is 18 m/s. It is moving at a constant speed. It is 21 meters on the right and 20 meters in front of the ego agent. It is on the right of the intersection and 31 meters away from the intersection center. It is heading right of the ego agent.
adversary2 = new Car at Vector(20, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

