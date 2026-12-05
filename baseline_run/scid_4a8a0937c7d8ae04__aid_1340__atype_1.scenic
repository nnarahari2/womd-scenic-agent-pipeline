# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_4a8a0937c7d8ae04__aid_1340__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: U-turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. It is not moving. It is 15 meters behind and 9 meters on the left of the ego agent. The traffic light for it is red 7.7 meters ahead. It is approaching a crosswalk 3 meters ahead.
adversary0 = new Car at Vector(0, 9, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Its current speed is 0 meters per second. It is on the same side of the intersection as the ego agent and 26 meters away from the intersection center. It is approaching a crosswalk 1 meter ahead.
adversary1 = new Car at Vector(-26, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. It is not moving. It is 19 meters behind and 7 meters on the left of the ego agent. The traffic light for it is red 6.4 meters ahead. It is approaching a crosswalk 3 meters ahead.
adversary3 = new Car at Vector(0, 7, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

