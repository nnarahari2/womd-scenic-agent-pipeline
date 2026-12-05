# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_960107fbbe1a9144__aid_3201__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 4
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 19 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 4 meters on the right and 2 meters behind the ego agent. Surrounding agent #0 is heading towards the intersection on the same side as the ego agent. The lane position of surrounding agent #0 is not specified.
adversary0 = new Car at Vector(-2, 0, 0)
    facing 0
    with speed 19
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. The speed of surrounding agent #1 is 1 m/s. Surrounding agent #1 is moving at a constant speed. Surrounding agent #1 is 39 meters in front and 16 meters on the left of the ego agent. Surrounding agent #1 is heading towards the intersection on the left of the intersection. The lane position of surrounding agent #1 is not specified. Yes, surrounding agent #1 is at a stop sign.
adversary1 = new Car at Vector(0, 16, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is stationary. Surrounding agent #3 is 22 meters in front and 19 meters on the right of the ego agent. Surrounding agent #3 is departing from the intersection on the right of the intersection. The lane position of surrounding agent #3 is not specified.
adversary3 = new Car at Vector(0, -19, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

