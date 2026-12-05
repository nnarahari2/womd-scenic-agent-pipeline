# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_aecf896c70a1cc7__aid_1262__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is stationary. Surrounding agent #0 is 13 meters in front of the ego agent and 8 meters on the right. Surrounding agent #0 is 7 meters away from the intersection center.
adversary0 = new Car at Vector(13, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 2 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 17 meters on the right and 12 meters in front of the ego agent. Surrounding agent #1 is 15 meters away from the intersection center.
adversary1 = new Car at Vector(12, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #200: Surrounding agent #200 is a pedestrian. Surrounding agent #200's current speed is 1 m/s. Surrounding agent #200 is moving at a constant speed. Surrounding agent #200 is 11 meters in front of the ego agent and 9 meters on the left. Surrounding agent #200 is 11 meters away from the intersection center.
adversary200 = new Car at Vector(11, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

