# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_6a996c806be3b611__aid_168__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 4
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 5 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 26 meters on the left and 11 meters in front of the ego agent. Surrounding agent #0 is 23 meters away from the intersection center. Surrounding agent #0 is heading right of the ego agent. The input does not provide information about a traffic light for surrounding agent #0. The input does not provide information about a stop sign for surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk. The input does not provide information about a speed bump for surrounding agent #0.
adversary0 = new Car at Vector(11, 0, 0)
    facing 0
    with speed 5
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. The speed of surrounding agent #2 is 0 m/s. Surrounding agent #2 is decelerating. Surrounding agent #2 is 18 meters in front and 18 meters on the left of the ego agent. Surrounding agent #2 is 14 meters away from the intersection center. Surrounding agent #2 is heading right of the ego agent. The input does not provide information about a traffic light for surrounding agent #2. The input does not provide information about a stop sign for surrounding agent #2. Yes, surrounding agent #2 is approaching a crosswalk. The input does not provide information about a speed bump for surrounding agent #2.
adversary2 = new Car at Vector(0, 18, 0)
    facing 0
    with speed 0
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #3: Surrounding agent #3 is a vehicle. The speed of surrounding agent #3 is 7 m/s. Surrounding agent #3 is decelerating. Surrounding agent #3 is 27 meters on the right and 22 meters in front of the ego agent. Surrounding agent #3 is 31 meters away from the intersection center. Surrounding agent #3 is heading left of the ego agent. The input does not provide information about a traffic light for surrounding agent #3. The input does not provide information about a stop sign for surrounding agent #3. The input does not provide information about a crosswalk for surrounding agent #3. The input does not provide information about a speed bump for surrounding agent #3.
adversary3 = new Car at Vector(22, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

