# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_7f8fe4b1dbb1d0a__aid_2119__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 14
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 3 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 12 meters behind the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent. Surrounding agent #0 is on the same lane as the ego agent. The traffic light for surrounding agent #0 is red. Yes, surrounding agent #0 is approaching a crosswalk 3 meters ahead.
adversary0 = new Car at Vector(-12, 0, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 2 m/s. Surrounding agent #2 is decelerating. Surrounding agent #2 is 17 meters on the left and 10 meters in front of the ego agent. Surrounding agent #2 is on the left of the intersection. This information is not provided. This information is not provided. Yes, surrounding agent #2 is approaching a crosswalk 3 meters ahead.
adversary2 = new Car at Vector(10, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

