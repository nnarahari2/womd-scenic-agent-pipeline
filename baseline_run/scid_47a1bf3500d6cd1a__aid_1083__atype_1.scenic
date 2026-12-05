# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_47a1bf3500d6cd1a__aid_1083__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 13 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 19 meters on the right and 16 meters in front of the ego agent. Surrounding agent #0 is on the right of the intersection and 22 meters away from the intersection center. Surrounding agent #0 is heading left of the ego agent.
adversary0 = new Car at Vector(16, 0, 0)
    facing 0
    with speed 13
    with blueprint 'vehicle.lincoln.mkz_2017'

