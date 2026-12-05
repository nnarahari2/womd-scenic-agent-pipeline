# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_9fa03268196117ba__aid_19__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 10
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 5 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 31 meters in front of the ego agent. Surrounding agent #0 is heading towards the intersection and is at the opposite side of the intersection. Surrounding agent #0 is on the same lane as the ego agent. Surrounding agent #0 is heading the opposite direction as the ego agent. Surrounding agent #0 is 22 meters away from the intersection center.
adversary0 = new Car at Vector(31, 0, 0)
    facing 3.142
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

