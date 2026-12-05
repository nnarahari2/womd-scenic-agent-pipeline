# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_9b39b6fa3cf0c121__aid_1240__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 8
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0 is not moving. Surrounding agent #0 is not moving. Surrounding agent #0 is 22 meters in front of the ego agent and on the same lane. Surrounding agent #0 is at the opposite side of the intersection. Surrounding agent #0 is heading towards the intersection. No, there is no mention of a traffic light affecting surrounding agent #0. The input does not specify if there is a stop sign near surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk. The crosswalk is 1 meter ahead of surrounding agent #0. No, there is no mention of a speed bump in relation to surrounding agent #0.
adversary0 = new Car at Vector(22, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is not moving. Surrounding agent #2 is 16 meters on the right of the ego agent and 8 meters in front of it. Surrounding agent #2 is on the right of the intersection. Surrounding agent #2 is heading right of the ego agent. No, there is no mention of a traffic light affecting surrounding agent #2. The input does not specify if there is a stop sign near surrounding agent #2. No, there is no mention of surrounding agent #2 approaching a crosswalk. No, there is no mention of a speed bump in relation to surrounding agent #2.
adversary2 = new Car at Vector(0, -16, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is not moving. Surrounding agent #3 is 18 meters on the right of the ego agent and 11 meters in front of it. Surrounding agent #3 is on the right of the intersection. Surrounding agent #3 is heading left of the ego agent. No, there is no mention of a traffic light affecting surrounding agent #3. The input does not specify if there is a stop sign near surrounding agent #3. Yes, surrounding agent #3 is approaching a crosswalk. The crosswalk is 3 meters ahead of surrounding agent #3. No, there is no mention of a speed bump in relation to surrounding agent #3.
adversary3 = new Car at Vector(0, -18, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

