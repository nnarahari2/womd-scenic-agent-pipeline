# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_54aa65a033ab8fbc__aid_2067__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 4
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 1 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 13 meters on the left and 11 meters in front of the ego agent. Surrounding agent #0 is in the intersection. Surrounding agent #0 is heading right of the ego agent. Yes, surrounding agent #0 is approaching a stop sign.
adversary0 = new Car at Vector(11, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

