# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_55944188d0182a21__aid_2970__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 1 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 11 meters behind the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent.
adversary0 = new Car at Vector(-11, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. The current speed of surrounding agent #1 is 7 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 24 meters in front of the ego agent. Surrounding agent #1 is at the opposite side of the intersection.
adversary1 = new Car at Vector(24, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. The current speed of surrounding agent #3 is 1 m/s. Surrounding agent #3 is accelerating. Surrounding agent #3 is 13 meters on the left of the ego agent. Surrounding agent #3 is on the left of the intersection. Yes, surrounding agent #3 is at a stop sign.
adversary3 = new Car at Vector(0, 13, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

