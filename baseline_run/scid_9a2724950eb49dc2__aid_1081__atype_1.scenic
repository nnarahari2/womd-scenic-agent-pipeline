# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_9a2724950eb49dc2__aid_1081__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 16
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 15 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 3 meters on the right and 1 meter behind the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent and is heading towards the intersection. The traffic light for surrounding agent #0 is green.
adversary0 = new Car at Vector(-1, 0, 0)
    facing 0
    with speed 15
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 2 m/s. Surrounding agent #2 is accelerating. Surrounding agent #2 is 13 meters behind and 3 meters on the left of the ego agent. Surrounding agent #2 is on the same side of the intersection as the ego agent and is heading towards the intersection. The traffic light for surrounding agent #2 is green. Yes, surrounding agent #2 is approaching a crosswalk 2 meters ahead.
adversary2 = new Car at Vector(0, 3, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 3 m/s. Surrounding agent #3 is decelerating. Surrounding agent #3 is 29 meters in front and 7 meters on the left of the ego agent. Surrounding agent #3 is at the opposite side of the intersection and is heading towards the intersection.
adversary3 = new Car at Vector(0, 7, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

