# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_72a773c12c26c762__aid_242__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 20
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 20 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 15 meters behind the ego agent. Surrounding agent #0 is on the left of the intersection. Surrounding agent #0 is heading towards the intersection.
adversary0 = new Car at Vector(-15, 0, 0)
    facing 0
    with speed 20
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 20 m/s. Surrounding agent #2 is moving at a constant speed. Surrounding agent #2 is 4 meters on the right and 1 meter in front of the ego agent. Surrounding agent #2 is departing from the intersection.
adversary2 = new Car at Vector(1, 0, 0)
    facing 0
    with speed 20
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 21 m/s. Surrounding agent #3 is moving at a constant speed. Surrounding agent #3 is 14 meters in front and 7 meters on the right of the ego agent. Surrounding agent #3 is departing from the intersection.
adversary3 = new Car at Vector(0, -7, 0)
    facing 0
    with speed 21
    with blueprint 'vehicle.lincoln.mkz_2017'

