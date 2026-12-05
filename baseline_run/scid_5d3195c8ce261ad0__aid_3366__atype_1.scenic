# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_5d3195c8ce261ad0__aid_3366__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: right turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 12
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is 17 meters in front of the ego agent and 5 meters on the left. Surrounding agent #0 is on the right of the intersection and 10 meters away from the intersection center.
adversary0 = new Car at Vector(17, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 1 m/s. Surrounding agent #2 is 14 meters behind the ego agent and 5 meters on the right. Surrounding agent #2 is on the same side of the intersection as the ego agent and 29 meters away from the intersection center. Surrounding agent #2 is approaching a stop sign 7 meters ahead.
adversary2 = new Car at Vector(-14, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 17 m/s. Surrounding agent #3 is 16 meters in front of the ego agent and 14 meters on the right. Surrounding agent #3 is on the right of the intersection and 26 meters away from the intersection center. Surrounding agent #3 is moving at a constant speed.
adversary3 = new Car at Vector(16, 0, 0)
    facing 0
    with speed 17
    with blueprint 'vehicle.lincoln.mkz_2017'

