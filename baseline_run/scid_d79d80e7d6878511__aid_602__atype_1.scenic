# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_d79d80e7d6878511__aid_602__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 10
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 1 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 26 meters in front of the ego agent and 13 meters on the left. Surrounding agent #0 is 29 meters away from the ego agent.
adversary0 = new Car at Vector(26, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is stationary. Surrounding agent #2 is 23 meters behind the ego agent and 13 meters on the right. Surrounding agent #2 is 52 meters away from the intersection center. Yes, surrounding agent #2 is approaching a stop sign. The stop sign is 3 meters ahead of surrounding agent #2.
adversary2 = new Car at Vector(-23, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

