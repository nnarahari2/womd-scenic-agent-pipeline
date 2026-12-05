# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_4b6efbc0207ea73a__aid_839__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 11
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is stationary. Surrounding agent #0 is 21 meters in front of the ego agent and 13 meters on the left. Surrounding agent #0 is 9 meters away from the intersection center. Surrounding agent #0 is heading right of the ego agent. Yes, surrounding agent #0 is at a stop sign. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead.
adversary0 = new Car at Vector(21, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

