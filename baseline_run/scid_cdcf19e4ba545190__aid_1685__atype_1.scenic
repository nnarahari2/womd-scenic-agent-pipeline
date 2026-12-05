# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_cdcf19e4ba545190__aid_1685__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Its current speed is 9 m/s. It is moving at a constant speed. It is 23 meters on the left and 12 meters in front of the ego agent. It is in the intersection. It is heading left of the ego agent.
adversary0 = new Car at Vector(12, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Its current speed is 1 m/s. It is decelerating. It is 10 meters behind the ego agent. It is heading towards the intersection on the same side as the ego agent. It is heading in the same direction as the ego agent. Yes, it is approaching a stop sign 15 meters ahead.
adversary1 = new Car at Vector(-10, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Its current speed is 12 m/s. It is decelerating. It is 24 meters on the right and 18 meters in front of the ego agent. It is heading towards the intersection on the same side as the ego agent. It is heading left of the ego agent.
adversary2 = new Car at Vector(18, 0, 0)
    facing 0
    with speed 12
    with blueprint 'vehicle.lincoln.mkz_2017'

