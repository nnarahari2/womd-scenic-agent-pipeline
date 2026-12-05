# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_74fa302963ca30b3__aid_40__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is stationary. Surrounding agent #0 is 22 meters in front of and 13 meters to the right of the ego agent. Surrounding agent #0 is 19 meters away from the intersection center. Surrounding agent #0 is heading towards the intersection. Yes, surrounding agent #0 is approaching a crosswalk 1 meter ahead.
adversary0 = new Car at Vector(0, -13, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #1: Surrounding agent #1 is a vehicle. Surrounding agent #1's current speed is 2 m/s. Surrounding agent #1 is moving at a constant speed. Surrounding agent #1 is 32 meters in front of and 4 meters to the left of the ego agent. Surrounding agent #1 is 19 meters away from the intersection center. Surrounding agent #1 is heading towards the intersection. Yes, surrounding agent #1 is approaching a crosswalk 2 meters ahead.
adversary1 = new Car at Vector(0, 4, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 7 m/s. Surrounding agent #2 is decelerating. Surrounding agent #2 is 47 meters in front of and 4 meters to the left of the ego agent. Surrounding agent #2 is 34 meters away from the intersection center. Surrounding agent #2 is heading towards the intersection. Yes, surrounding agent #2 is approaching a crosswalk 4 meters ahead.
adversary2 = new Car at Vector(0, 4, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

