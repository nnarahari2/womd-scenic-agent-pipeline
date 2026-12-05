# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_acb03d5c429dbe44__aid_1490__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 9 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 5 meters behind and 3 meters on the right of the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent and is 21 meters away from the intersection center. The lane information for surrounding agent #0 is not provided. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading in the same direction as the ego agent. No traffic light is mentioned for surrounding agent #0. No stop sign is mentioned for surrounding agent #0. No crosswalk is mentioned for surrounding agent #0. No speed bump is mentioned for surrounding agent #0.
adversary0 = new Car at Vector(0, -3, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is not moving. Surrounding agent #2 is 10 meters on the left and 4 meters behind the ego agent. Surrounding agent #2 is on the same side of the intersection as the ego agent and is 22 meters away from the intersection center. The lane information for surrounding agent #2 is not provided. Surrounding agent #2 is heading the opposite direction as the ego agent. Surrounding agent #2 is heading the opposite direction as the ego agent. The traffic light for surrounding agent #2 is red. No stop sign is mentioned for surrounding agent #2. Yes, surrounding agent #2 is approaching a crosswalk 3 meters ahead. No speed bump is mentioned for surrounding agent #2.
adversary2 = new Car at Vector(-4, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is not moving. Surrounding agent #3 is 11 meters on the left and 10 meters behind the ego agent. Surrounding agent #3 is on the same side of the intersection as the ego agent and is 28 meters away from the intersection center. The lane information for surrounding agent #3 is not provided. Surrounding agent #3 is heading the opposite direction as the ego agent. Surrounding agent #3 is heading the opposite direction as the ego agent. The traffic light for surrounding agent #3 is red. No stop sign is mentioned for surrounding agent #3. Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead. No speed bump is mentioned for surrounding agent #3.
adversary3 = new Car at Vector(-10, 0, 0)
    facing 3.142
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

