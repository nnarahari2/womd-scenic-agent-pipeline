# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_407dfb59ca44f10f__aid_532__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 16 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 27 meters behind and 3 meters on the right of the ego agent. Surrounding agent #0 is heading towards the intersection on the same side as the ego agent. Surrounding agent #0 is heading in the same direction as the ego agent.
adversary0 = new Car at Vector(0, -3, 0)
    facing 0
    with speed 16
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 0 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 15 meters on the left and 13 meters in front of the ego agent. Surrounding agent #1 is heading towards the intersection on the left of the intersection. Surrounding agent #1 is heading right of the ego agent. Yes, surrounding agent #1 is at a stop sign.
adversary1 = new Car at Vector(13, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #200: Surrounding agent #200 is a pedestrian. Surrounding agent #200's current speed is 1 m/s. Surrounding agent #200 is moving at a constant speed. Surrounding agent #200 is 16 meters behind and 14 meters on the left of the ego agent. Surrounding agent #200 is heading towards the intersection on the same side as the ego agent. Surrounding agent #200 is heading in the same direction as the ego agent.
adversary200 = new Car at Vector(0, 14, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

