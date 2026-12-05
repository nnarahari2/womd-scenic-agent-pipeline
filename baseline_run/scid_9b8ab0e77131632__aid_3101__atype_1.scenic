# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_9b8ab0e77131632__aid_3101__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 6
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is stationary. Surrounding agent #0 is 26 meters in front of the ego agent and 9 meters on the left. Surrounding agent #0 is in the intersection. Surrounding agent #0 is heading the opposite direction as the ego agent. Yes, surrounding agent #0 is approaching a stop sign 0 meters ahead. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead.
adversary0 = new Car at Vector(26, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 3 m/s. Surrounding agent #1 is decelerating. Surrounding agent #1 is 9 meters behind the ego agent. Surrounding agent #1 is heading towards the intersection on the same side as the ego agent. Surrounding agent #1 is heading in the same direction as the ego agent. The traffic light for surrounding agent #1 is red. Yes, surrounding agent #1 is approaching a crosswalk 4 meters ahead.
adversary1 = new Car at Vector(-9, 0, 0)
    facing 0
    with speed 3
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is stationary. Surrounding agent #3 is 10 meters on the right of the ego agent and 0 meters behind. Surrounding agent #3 is heading towards the intersection on the same side as the ego agent. Surrounding agent #3 is heading in the same direction as the ego agent. The traffic light for surrounding agent #3 is red. Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead.
adversary3 = new Car at Vector(0, -10, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

