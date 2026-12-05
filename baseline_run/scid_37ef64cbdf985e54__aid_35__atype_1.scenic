# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_37ef64cbdf985e54__aid_35__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 5 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 23 meters on the left and 12 meters in front of the ego agent. Surrounding agent #0 is on the left of the intersection and 22 meters away from the intersection center. Surrounding agent #0 is heading right of the ego agent. Surrounding agent #0 is approaching a stop sign and a speed bump.
adversary0 = new Car at Vector(12, 0, 0)
    facing 0
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

