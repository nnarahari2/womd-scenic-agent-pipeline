# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_d8fa9f4e9c138bb7__aid_207__atype_1.json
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

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1 is not moving. Surrounding agent #1 is 18 meters on the right and 6 meters behind the ego agent. Surrounding agent #1 is on the same side of the intersection as the ego agent. Yes, surrounding agent #1 is approaching a stop sign.
adversary1 = new Car at Vector(-6, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #200: Surrounding agent #200 is a pedestrian. Surrounding agent #200 is not moving. Surrounding agent #200 is 6 meters on the right and 2 meters in front of the ego agent. Surrounding agent #200 is departing from the intersection and is on the same side as the ego agent.
adversary200 = new Car at Vector(2, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #201: Surrounding agent #201 is a pedestrian. Surrounding agent #201 is not moving. Surrounding agent #201 is 6 meters on the right and 3 meters in front of the ego agent. Surrounding agent #201 is departing from the intersection and is on the same side as the ego agent.
adversary201 = new Car at Vector(3, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

