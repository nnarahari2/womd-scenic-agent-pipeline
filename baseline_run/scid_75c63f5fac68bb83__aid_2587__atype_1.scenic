# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_75c63f5fac68bb83__aid_2587__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 14
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 2 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 13 meters in front of the ego agent and 12 meters on the left. Surrounding agent #0 is in the intersection and 17 meters away from the ego agent. Surrounding agent #0 is heading left of the ego agent.
adversary0 = new Car at Vector(13, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

