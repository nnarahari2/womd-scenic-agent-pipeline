# Scenic 2.1.0b4 scene generated from the corresponding QA JSON.
# Source: scid_a3ad5e189fa0ec74__aid_2478__atype_1.json
# Coordinate convention: ego-relative local frame; +x is ego-forward, +y is ego-left.
# Ego maneuver described by source: straight.
param map = localPath('/home/nitya/CARLA/CarlaUE4/Content/Carla/Maps/OpenDrive/Town05.xodr')
param carla_map = 'Town05'
model scenic.simulators.carla.model

# All vehicles use the requested Lincoln MKZ blueprint.
ego = new Car at Vector(0, 0, 0)
    facing 0
    with speed 9
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #0: Surrounding agent #0 is a vehicle. The speed of surrounding agent #0 is 7 m/s. Surrounding agent #0 is decelerating. Surrounding agent #0 is 24 meters in front of the ego agent and 22 meters on the right. Surrounding agent #0 is on the right of the intersection and 32 meters away from the intersection center. The input does not specify the lane of surrounding agent #0. Surrounding agent #0 is heading towards the intersection. Surrounding agent #0 is heading left of the ego agent. No, the scenario does not mention a traffic light for surrounding agent #0. No, the scenario does not mention a stop sign for surrounding agent #0. Yes, surrounding agent #0 is approaching a crosswalk 4 meters ahead. No, the scenario does not mention a speed bump for surrounding agent #0.
adversary0 = new Car at Vector(24, 0, 0)
    facing 0
    with speed 7
    with blueprint 'vehicle.lincoln.mkz_2017'

# Surrounding agent #2: Surrounding agent #2 is a vehicle. The speed of surrounding agent #2 is 18 m/s. Surrounding agent #2 is accelerating. Surrounding agent #2 is 29 meters behind the ego agent and 15 meters on the left. Surrounding agent #2 is on the same side of the intersection as the ego agent and 49 meters away from the intersection center. The input does not specify the lane of surrounding agent #2. Surrounding agent #2 is departing from the intersection. Surrounding agent #2 is heading the opposite direction as the ego agent. No, the scenario does not mention a traffic light for surrounding agent #2. No, the scenario does not mention a stop sign for surrounding agent #2. No, the scenario does not mention a crosswalk for surrounding agent #2. No, the scenario does not mention a speed bump for surrounding agent #2.
adversary2 = new Car at Vector(-29, 0, 0)
    facing 3.142
    with speed 18
    with blueprint 'vehicle.lincoln.mkz_2017'

