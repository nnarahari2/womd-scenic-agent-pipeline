# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_ed76bc166f0be7f6__aid_1693__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 17
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 8 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 31 meters on the left and 6 meters in front of the ego agent. Surrounding agent #0 is 36 meters away from the intersection center. Surrounding agent #0 is heading right of the ego agent. The traffic light for surrounding agent #0 is red. Yes, surrounding agent #0 is approaching a crosswalk 4 meters ahead.
adversary0 = new Car at Vector(6, 0, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

