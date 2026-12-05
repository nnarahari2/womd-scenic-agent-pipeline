# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_28d07a575c984ddf__aid_2837__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 6 m/s. Surrounding agent #1 is accelerating. Surrounding agent #1 is 17 meters on the left and 5 meters behind the ego agent. Surrounding agent #1 is on the right of the intersection.
adversary1 = new Car at Vector(-5, 0, 0)
    facing 0
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 17 m/s. Surrounding agent #2 is moving at a constant speed. Surrounding agent #2 is 18 meters on the right and 17 meters behind the ego agent. Surrounding agent #2 is on the left of the intersection. The traffic light for surrounding agent #2 is green.
adversary2 = new Car at Vector(-17, 0, 0)
    facing 0
    with speed 17
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 18 m/s. Surrounding agent #3 is accelerating. Surrounding agent #3 is 28 meters on the right and 12 meters behind the ego agent. Surrounding agent #3 is on the left of the intersection.
adversary3 = new Car at Vector(-12, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

