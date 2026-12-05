# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_c1e54a80254c1ee4__aid_1333__atype_1.json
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

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is 20 meters in front of the ego agent, 9 meters to the left, heading towards the intersection, and at the opposite side of the intersection, 8 meters away from the intersection center. Surrounding agent #0 is heading the opposite direction as the ego agent. No, there is no mention of a traffic light influencing surrounding agent #0. No, there is no mention of a stop sign for surrounding agent #0. Surrounding agent #0 is approaching a crosswalk 4 meters ahead. No, there is no mention of a speed bump affecting surrounding agent #0.
adversary0 = new Car at Vector(20, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is 14 meters in front of the ego agent, 10 meters to the right, on the right of the intersection, and 19 meters away from the intersection center. Surrounding agent #2 is heading left of the ego agent. No, there is no mention of a traffic light influencing surrounding agent #2. No, there is no mention of a stop sign for surrounding agent #2. Surrounding agent #2 is approaching a crosswalk 1 meter ahead. No, there is no mention of a speed bump affecting surrounding agent #2.
adversary2 = new Car at Vector(14, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is 16 meters in front of the ego agent, 9 meters to the right, on the right of the intersection, and 18 meters away from the intersection center. Surrounding agent #3 is heading left of the ego agent. No, there is no mention of a traffic light influencing surrounding agent #3. No, there is no mention of a stop sign for surrounding agent #3. Surrounding agent #3 is approaching a crosswalk 2 meters ahead. No, there is no mention of a speed bump affecting surrounding agent #3.
adversary3 = new Car at Vector(16, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

