# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_3feee611d5e2970a__aid_3478__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 11
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The current speed of surrounding agent #0 is 2 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 17 meters on the right and 5 meters behind the ego agent. Surrounding agent #0 is on the right of the intersection and 16 meters away from the intersection center. The input does not specify the lane of surrounding agent #0. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading left of the ego agent. Yes, surrounding agent #0 is approaching a stop sign. The stop sign for surrounding agent #0 is 3 meters ahead of it. Yes, surrounding agent #0 is approaching a crosswalk. The crosswalk for surrounding agent #0 is 2 meters ahead of it. No, there is no mention of a speed bump for surrounding agent #0.
adversary0 = new Car at Vector(-5, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. The current speed of surrounding agent #2 is 8 m/s. Surrounding agent #2 is decelerating. Surrounding agent #2 is 28 meters in front and 18 meters on the right of the ego agent. Surrounding agent #2 is at the opposite side of the intersection and 30 meters away from the intersection center. The input does not specify the lane of surrounding agent #2. Surrounding agent #2 is heading towards the intersection. Surrounding agent #2 is heading left of the ego agent. Yes, surrounding agent #2 is approaching a stop sign. The stop sign for surrounding agent #2 is 16 meters ahead of it. Yes, surrounding agent #2 is approaching a crosswalk. The crosswalk for surrounding agent #2 is 4 meters ahead of it. No, there is no mention of a speed bump for surrounding agent #2.
adversary2 = new Car at Vector(0, -18, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

