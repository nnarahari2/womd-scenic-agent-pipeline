Scenic files generated from the 50 JSON QA scene descriptions.

Each .scenic file corresponds to the JSON with the same basename.
All vehicles use vehicle.lincoln.mkz_2017 and the requested Town05 map/model lines.

Coordinate convention:
- Ego-relative local frame, with +x forward and +y left.
- Explicit ego-relative offsets are used when supplied.
- Where a JSON only gives qualitative intersection-side descriptions, approximate
  positions are used and are commented in the corresponding Scenic file.
- The QA JSONs do not provide world-map coordinates or lane waypoint IDs, so these
  files encode scene-relative placements rather than exact Town05 road placements.
