# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_73eeff15f4ea2f4__aid_2440__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 2 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 12 meters behind the ego agent and on the same lane. Surrounding agent #0 is heading towards the intersection and is on the same side as the ego agent. Surrounding agent #0 is on the same lane as the ego agent. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading in the same direction as the ego agent. The input does not mention a traffic light for surrounding agent #0. Yes, surrounding agent #0 is approaching a stop sign. Surrounding agent #0 is approaching a crosswalk 3 meters ahead. No, there is no speed bump mentioned for surrounding agent #0.
adversary0 = new Car at Vector(-12, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. The speed of surrounding agent #1 is 7 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 20 meters on the left and 10 meters in front of the ego agent. Surrounding agent #1 is heading towards the intersection and is on the left of the intersection. The input does not specify the lane position of surrounding agent #1. Surrounding agent #1 is heading towards the intersection. Surrounding agent #1 is heading right of the ego agent. The input does not mention a traffic light for surrounding agent #1. Yes, surrounding agent #1 is approaching a stop sign. Surrounding agent #1 is approaching a crosswalk 4 meters ahead. No, there is no speed bump mentioned for surrounding agent #1.
adversary1 = new Car at Vector(10, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

