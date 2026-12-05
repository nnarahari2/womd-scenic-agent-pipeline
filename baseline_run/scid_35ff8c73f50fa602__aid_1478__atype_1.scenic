# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_35ff8c73f50fa602__aid_1478__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 15
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 4 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 12 meters behind the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent. The traffic light for surrounding agent #0 is red.
adversary0 = new Car at Vector(-12, 0, 0)
    facing 0
    with speed 4
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is stationary. Surrounding agent #2 is 18 meters to the left and 9 meters in front of the ego agent. Surrounding agent #2 is on the left of the intersection. The traffic light for surrounding agent #2 is red.
adversary2 = new Car at Vector(9, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

