# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_938f1e048389c59e__aid_3070__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: U-turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 2 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 16 meters in front of the ego agent. Surrounding agent #0 is on the left of the intersection. Surrounding agent #0 is on the same lane as the ego agent. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading the opposite direction as the ego agent. The traffic light for surrounding agent #0 is red. There is no stop sign mentioned for surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead. There is no speed bump mentioned for surrounding agent #0.
adversary0 = new Car at Vector(16, 0, 0)
    facing 3.142
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2's current speed is 1 m/s. Surrounding agent #2 is decelerating. Surrounding agent #2 is 18 meters in front of the ego agent and 5 meters on the right. Surrounding agent #2 is on the left of the intersection. The input does not specify which lane surrounding agent #2 is on. Surrounding agent #2 is heading towards the intersection. Surrounding agent #2 is heading the opposite direction as the ego agent. The traffic light for surrounding agent #2 is red. There is no stop sign mentioned for surrounding agent #2. Yes, surrounding agent #2 is approaching a crosswalk 2 meters ahead. There is no speed bump mentioned for surrounding agent #2.
adversary2 = new Car at Vector(18, 0, 0)
    facing 3.142
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is not moving. Surrounding agent #3 is 18 meters in front of the ego agent and 8 meters on the right. Surrounding agent #3 is on the left of the intersection. The input does not specify which lane surrounding agent #3 is on. Surrounding agent #3 is not moving but is on the left of the intersection. Surrounding agent #3 is heading the opposite direction as the ego agent. There is no traffic light mentioned for surrounding agent #3. There is no stop sign mentioned for surrounding agent #3. Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead. There is no speed bump mentioned for surrounding agent #3.
adversary3 = new Car at Vector(18, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

