# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_d12ed9dab29a81d0__aid_497__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 18 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 20 meters behind the ego agent. Surrounding agent #0 is on the left of the intersection. Surrounding agent #0 is heading towards the intersection.
adversary0 = new Car at Vector(-20, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 13 m/s. Surrounding agent #2 is moving at a constant speed. Surrounding agent #2 is 29 meters in front of the ego agent. Surrounding agent #2 is on the right of the intersection. Surrounding agent #2 is heading towards the intersection.
adversary2 = new Car at Vector(29, 0, 0)
    facing 0
    with speed 13
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 14 m/s. Surrounding agent #3 is accelerating. Surrounding agent #3 is 41 meters in front of the ego agent. Surrounding agent #3 is on the right of the intersection. Surrounding agent #3 is heading towards the intersection.
adversary3 = new Car at Vector(41, 0, 0)
    facing 0
    with speed 14
    with blueprint 'vehicle.lincoln.mkz_2017'

