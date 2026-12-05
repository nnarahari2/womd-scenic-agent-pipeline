# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_5b9daa6febfe1d8d__aid_1689__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 6 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 21 meters in front of the ego agent and 3 meters on the left. Surrounding agent #0 is on the right of the intersection and 17 meters away from the intersection center. Surrounding agent #0 is heading left of the ego agent.
adversary0 = new Car at Vector(21, 0, 0)
    facing 0
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

