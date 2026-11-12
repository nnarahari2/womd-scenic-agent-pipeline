"""
cheat_sheet.py

Locked-in locations in Town05 for the English-to-Scenic pipeline.

This file is the single source of truth for WHERE scenarios take place. All
generated Scenic scripts should reference locations from here rather than
inventing road IDs or coordinates.

Discovery was run via discovery/discover_town_05.scenic on Scenic 2.1.0b4 +
CARLA 0.9.13. All IDs and coordinates below are from that discovery run.

Conventions:
  - All positions in CARLA/Scenic world coordinates (meters).
  - Headings in degrees: 0° = +x (east), 90° = +y (north), 180° = -x (west),
    -90° = -y (south).
  - "Approach direction" names the direction the vehicle is COMING FROM
    (e.g. "north approach" means a vehicle traveling south into the intersection).
  - "Inside lane" = the lane closer to the intersection centerline; typically
    allows LEFT_TURN + STRAIGHT.
  - "Outside lane" = the lane farther from centerline; typically allows
    RIGHT_TURN + STRAIGHT.
"""

# -----------------------------------------------------------------------------
# MAP
# -----------------------------------------------------------------------------

TOWN = "Town05"
MAP_XODR_PATH = (
    "C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/"
    "tests/formats/opendrive/maps/CARLA/Town05.xodr"
)


# -----------------------------------------------------------------------------
# PRIMARY 4-WAY INTERSECTION
# -----------------------------------------------------------------------------
# Intersection idx=10 at (-49.1, -1.0). Clean cardinal headings, 8 incoming
# lanes, full maneuver set (LEFT_TURN, RIGHT_TURN, STRAIGHT). Long straight
# approaches on all four sides — good for scripted approach distances.

PRIMARY_4WAY = {
    "name": "central_4way",
    "intersection_index": 10,
    "position": (-49.1, -1.0),
    "approaches": {
        # approach_name: { incoming_lane_indices: { "inside": N, "outside": N },
        #                  road_id, heading_into_intersection_deg,
        #                  feeding_road_id, description }
        "south": {
            "road_id": "road18",
            "incoming_lane_indices": {"inside": 0, "outside": 1},
            "heading_into_intersection_deg": 91.0,
            "feeding_road_id": "road18",  # 21.3m straight segment
            "description": "From south, heading north. Vehicle spawns south of intersection.",
        },
        "east": {
            "road_id": "road0",
            "incoming_lane_indices": {"inside": 2, "outside": 3},
            "heading_into_intersection_deg": -180.0,
            "feeding_road_id": "road0",  # 53.6m straight, connects to idx=11
            "description": "From east, heading west. Long 53.6m straight approach.",
        },
        "north": {
            "road_id": "road17",
            "incoming_lane_indices": {"inside": 4, "outside": 5},
            "heading_into_intersection_deg": -90.0,
            "feeding_road_id": "road17",  # 11.2m, then road47 (51.8m)
            "description": "From north, heading south. Short road17 (11m), then road47.",
        },
        "west": {
            "road_id": "road1",
            "incoming_lane_indices": {"inside": 6, "outside": 7},
            "heading_into_intersection_deg": 0.0,
            "feeding_road_id": "road1",  # 49.6m straight, connects to idx=7
            "description": "From west, heading east. Long 49.6m straight approach.",
        },
    },
}


# -----------------------------------------------------------------------------
# SECONDARY 4-WAY INTERSECTION (backup / variety)
# -----------------------------------------------------------------------------
# Intersection idx=11 at (29.7, -0.3). Mirror of idx=10 on the east side.
# Same structure: 8 lanes, clean cardinal headings. Connected to idx=10
# via road0 (53.6m straight), so scenarios spanning both intersections are
# possible.

SECONDARY_4WAY = {
    "name": "east_4way",
    "intersection_index": 11,
    "position": (29.7, -0.3),
    "approaches": {
        "south": {
            "road_id": "road26",
            "incoming_lane_indices": {"inside": 0, "outside": 1},
            "heading_into_intersection_deg": 90.4,
            "feeding_road_id": "road26",
            "description": "From south, heading north.",
        },
        "east": {
            "road_id": "road39",
            "incoming_lane_indices": {"inside": 2, "outside": 3},
            "heading_into_intersection_deg": 179.7,
            "feeding_road_id": "road39",  # 46.7m straight
            "description": "From east, heading west. Connects toward idx=5.",
        },
        "north": {
            "road_id": "road25",
            "incoming_lane_indices": {"inside": 4, "outside": 5},
            "heading_into_intersection_deg": -90.3,
            "feeding_road_id": "road25",
            "description": "From north, heading south.",
        },
        "west": {
            "road_id": "road0",
            "incoming_lane_indices": {"inside": 6, "outside": 7},
            "heading_into_intersection_deg": 0.1,
            "feeding_road_id": "road0",  # 53.6m, shared with PRIMARY_4WAY east approach
            "description": "From west, heading east. Shared road0 with central_4way.",
        },
    },
}


# -----------------------------------------------------------------------------
# PRIMARY STRAIGHT ROAD
# -----------------------------------------------------------------------------
# road0: 53.6m, 4 lanes (2 each direction), dead straight. Connects the two
# primary intersections (idx=10 at west end, idx=11 at east end).
# Good for rear-end, following, cut-in scenarios.

PRIMARY_STRAIGHT = {
    "name": "central_straight",
    "road_id": "road0",
    "length_m": 53.6,
    "num_lanes": 4,
    "heading_deg": 180.0,  # technically the centerline direction; lanes go both ways
    "start_position": (17.2, -0.8),   # eastern end (adjacent to idx=11)
    "end_position": (-36.4, -0.9),    # western end (adjacent to idx=10)
    "connected_intersections": {
        "east_end": 11,   # SECONDARY_4WAY
        "west_end": 10,   # PRIMARY_4WAY
    },
    "description": (
        "53.6m straight 4-lane road running east-west between the two primary "
        "4-way intersections. Use for scenarios that need clear straight "
        "approach without intersection interference."
    ),
}


# -----------------------------------------------------------------------------
# DEFAULT VEHICLE BLUEPRINTS
# -----------------------------------------------------------------------------
# Using lincoln.mkz_2017 as default for consistency with NHTSA example and
# common CARLA documentation. Alternative blueprints are valid CARLA models.

VEHICLE_BLUEPRINTS = {
    "default": "vehicle.lincoln.mkz_2017",
    "sedan_alt": "vehicle.audi.tt",
    "sports": "vehicle.ford.mustang",
    "truck": "vehicle.carlamotors.carlacola",
}


# -----------------------------------------------------------------------------
# USAGE NOTES
# -----------------------------------------------------------------------------
"""
Example usage in a Scenic file (Scenic 2.x syntax):

    ## Import the location data by hand — Scenic doesn't import .py files
    ## directly, so copy the relevant IDs into your scenario as constants.

    param map = 'C:/Users/ctsd-lab-ug/Downloads/Scenic-2.1.0b4/Scenic-2.1.0b4/tests/formats/opendrive/maps/CARLA/Town05.xodr'
    param carla_map = 'Town05'
    model scenic.simulators.carla.model

    ## Central 4-way intersection (idx=10)
    INTERSECTION_INDEX = 10
    intersection = list(network.intersections)[INTERSECTION_INDEX]

    ## East approach, outside lane (lane index 3, allows RIGHT_TURN + STRAIGHT)
    ego_approach_lane = intersection.incomingLanes[3]

    ## West approach, inside lane (lane index 6, allows LEFT_TURN + STRAIGHT)
    adv_approach_lane = intersection.incomingLanes[6]

The system prompt (to be written next) will instruct the LLM to reference
these constants by name and never invent new road IDs or coordinates.
"""
