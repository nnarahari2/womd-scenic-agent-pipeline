# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_ad121b23159f59c9__aid_777__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 2 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 16 meters in front of the ego agent and 10 meters on the right. Surrounding agent #0 is on the same side of the intersection as the ego agent and is heading towards the intersection. Surrounding agent #0 is heading left of the ego agent. There is no traffic light mentioned for surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead.
adversary0 = new Car at Vector(16, 0, 0)
    facing 0
    with speed 2
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is stationary. Surrounding agent #2 is 11 meters on the right of the ego agent and 6 meters in front. Surrounding agent #2 is on the left of the intersection and is 15 meters away from the intersection center. Surrounding agent #2 is heading left of the ego agent. There is no traffic light mentioned for surrounding agent #2. Yes, surrounding agent #2 is approaching a crosswalk 2 meters ahead.
adversary2 = new Car at Vector(0, -11, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3 is not moving. Surrounding agent #3 is stationary. Surrounding agent #3 is 10 meters in front of the ego agent and 9 meters on the right. Surrounding agent #3 is on the left of the intersection and is 16 meters away from the intersection center. Surrounding agent #3 is heading left of the ego agent. There is no traffic light mentioned for surrounding agent #3. Yes, surrounding agent #3 is approaching a crosswalk 2 meters ahead. There are no speed bumps mentioned for surrounding agents #0, #2, and #3.
adversary3 = new Car at Vector(10, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

