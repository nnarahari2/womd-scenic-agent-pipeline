# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_a675349a825df638__aid_1732__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 12
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 5 m/s. Surrounding agent #0 is moving at a constant speed. Surrounding agent #0 is 25 meters in front of the ego agent and 8 meters to the left. Surrounding agent #0 is in the intersection. Surrounding agent #0 is heading the opposite direction as the ego agent. Surrounding agent #0 is approaching a crosswalk 3 meters ahead.
adversary0 = new Car at Vector(25, 0, 0)
    facing 3.142
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 11 m/s. Surrounding agent #2 is accelerating. Surrounding agent #2 is 8 meters to the left and 1 meter behind the ego agent. Surrounding agent #2 is departing from the intersection. Surrounding agent #2 is heading the opposite direction as the ego agent. Surrounding agent #2 is approaching a crosswalk 1 meter ahead.
adversary2 = new Car at Vector(-1, 0, 0)
    facing 3.142
    with speed 11
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is stationary. Surrounding agent #3 is 29 meters in front of the ego agent and 13 meters to the left. Surrounding agent #3 is at the opposite side of the intersection. Surrounding agent #3 is heading left of the ego agent. Surrounding agent #3 is at a red traffic light and is approaching a crosswalk 2 meters ahead.
adversary3 = new Car at Vector(29, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

