# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_c80566c7b3662802__aid_2697__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 1 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 26 meters in front of the ego agent and 11 meters on the right. Surrounding agent #0 is 14 meters away from the intersection center. Surrounding agent #0 is heading towards the intersection. Yes, surrounding agent #0 is approaching a stop sign 2 meters ahead. Surrounding agent #0 is approaching a crosswalk 2 meters ahead.
adversary0 = new Car at Vector(26, 0, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is stationary. Surrounding agent #2 is 19 meters on the left of the ego agent and 1 meter in front. Surrounding agent #2 is 25 meters away from the intersection center. Surrounding agent #2 is on the left of the intersection.
adversary2 = new Car at Vector(0, 19, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #200: Surrounding agent #200 is a pedestrian. The speed of surrounding agent #200 is 2 m/s. Surrounding agent #200 is moving at a constant speed. Surrounding agent #200 is 5 meters on the right of the ego agent and 5 meters behind. Surrounding agent #200 is 26 meters away from the intersection center. Surrounding agent #200 is heading towards the intersection. Yes, surrounding agent #200 is approaching a crosswalk 3 meters ahead.
adversary200 = new Car at Vector(0, -5, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

