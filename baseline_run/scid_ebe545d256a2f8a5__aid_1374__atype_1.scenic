# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_ebe545d256a2f8a5__aid_1374__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: left turn.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. Surrounding agent #0's current speed is 1 m/s. Surrounding agent #0 is accelerating. Surrounding agent #0 is 11 meters behind and 3 meters on the left of the ego agent. Surrounding agent #0 is on the same side of the intersection as the ego agent and is 17 meters away from the intersection center. The input does not specify the lane for surrounding agent #0. Surrounding agent #0 is heading towards the intersection. The traffic light for surrounding agent #0 is green 3.8 meters ahead. There is no stop sign mentioned for surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk 2 meters ahead. No speed bumps are mentioned for surrounding agent #0.
adversary0 = new Car at Vector(0, 3, 0)
    facing 0
    with speed 1
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. Surrounding agent #2 is not moving. Surrounding agent #2 is stationary. Surrounding agent #2 is 19 meters behind the ego agent and on the same lane. Surrounding agent #2 is on the same side of the intersection as the ego agent and is 24 meters away from the intersection center. Surrounding agent #2 is heading in the same direction as the ego agent towards the intersection. The traffic light for surrounding agent #2 is green 10.9 meters ahead. There is no stop sign mentioned for surrounding agent #2. Yes, surrounding agent #2 is approaching a crosswalk 3 meters ahead. No speed bumps are mentioned for surrounding agent #2.
adversary2 = new Car at Vector(-19, 0, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. Surrounding agent #3's current speed is 15 m/s. Surrounding agent #3 is moving at a constant speed. Surrounding agent #3 is 25 meters behind and 10 meters on the left of the ego agent. Surrounding agent #3 is on the same side of the intersection as the ego agent and is 31 meters away from the intersection center. Surrounding agent #3 is departing from the intersection. There is no traffic light mentioned for surrounding agent #3. There is no stop sign mentioned for surrounding agent #3. There is no crosswalk mentioned for surrounding agent #3. No speed bumps are mentioned for surrounding agent #3.
adversary3 = new Car at Vector(0, 10, 0)
    facing 0
    with speed 15
    with blueprint 'vehicle.lincoln.mkz_2017'

