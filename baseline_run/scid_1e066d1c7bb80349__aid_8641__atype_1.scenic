# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_1e066d1c7bb80349__aid_8641__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 6 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 19 meters in front of the ego agent and 6 meters on the left. Surrounding agent #0 is 19 meters away from the intersection center. Surrounding agent #0 is heading the opposite direction as the ego agent. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead. No, there is no mention of a traffic light affecting surrounding agent #0. No, there is no mention of a stop sign for surrounding agent #0. No, there is no mention of a speed bump for surrounding agent #0.
adversary0 = new Car at Vector(19, 0, 0)
    facing 3.142
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

