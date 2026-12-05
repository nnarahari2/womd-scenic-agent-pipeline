# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_4d25197ac7f908d8__aid_1357__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 10
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 9 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 8 meters in front of the ego agent and 7 meters on the right. Surrounding agent #0 is in the intersection. Surrounding agent #0 is heading in the same direction as the ego agent. Surrounding agent #0 is approaching a crosswalk 3 meters ahead.
adversary0 = new Car at Vector(8, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1 is not moving. Surrounding agent #1 is stationary. Surrounding agent #1 is 22 meters in front of the ego agent and on the same lane. Surrounding agent #1 is departing from the intersection and is at the opposite side of the intersection. Surrounding agent #1 is heading the opposite direction as the ego agent. Surrounding agent #1 is approaching a crosswalk 0 meters ahead.
adversary1 = new Car at Vector(22, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

