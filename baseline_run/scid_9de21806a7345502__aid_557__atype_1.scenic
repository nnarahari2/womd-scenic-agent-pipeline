# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_9de21806a7345502__aid_557__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 14 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 58 meters on the left and 10 meters behind the ego agent. Surrounding agent #0 is on the left of the intersection and 61 meters away from the intersection center. Surrounding agent #0 is heading right of the ego agent.
adversary0 = new Car at Vector(-10, 0, 0)
    facing 0
    with speed 14
    with blueprint 'vehicle.lincoln.mkz_2017'

