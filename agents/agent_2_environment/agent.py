import re
import yaml


# Converts number words into numbers
NUMBER_WORDS = {
    "one": 1,
    "two": 2,
    "three": 3,
    "four": 4,
    "five": 5,
    "six": 6,
}


def extract_number(text):
    """
    Find a number written either as a digit or as a word.

    Examples:
    "3 meters" -> 3
    "three lanes" -> 3
    "2.0 meters" -> 2.0
    """

    text = text.lower()

    # First look for digits such as:
    # 3
    # 4
    # 2.0
    number_match = re.search(r"\b\d+(?:\.\d+)?\b", text)

    if number_match:
        number = float(number_match.group())

        # Turn 3.0 into 3
        if number.is_integer():
            return int(number)

        return number

    # If there are no digits, look for number words
    for word, number in NUMBER_WORDS.items():
        if re.search(rf"\b{word}\b", text):
            return number

    return None


def extract_distance(text):
    """
    Extract a number connected to meter/meters.

    Examples:
    "crosswalk 4 meters ahead" -> 4
    "speed bump three meters ahead" -> 3
    """

    text = text.lower()

    # Digit version:
    # 4 meters
    # 2.0 meters
    match = re.search(
        r"\b(\d+(?:\.\d+)?)\s*(?:meter|meters)\b",
        text
    )

    if match:
        number = float(match.group(1))

        if number.is_integer():
            return int(number)

        return number

    # Word version:
    # one meter
    # three meters
    for word, number in NUMBER_WORDS.items():
        pattern = rf"\b{word}\s+(?:meter|meters)\b"

        if re.search(pattern, text):
            return number

    return None


def extract_intersection_center(text):
    """
    Extract intersection-center distances based on direction.

    Example:
    "14 meters in front and 2 meters on the left"

    becomes:
    front_m = 14
    left_m = 2
    """

    result = {
        "front_m": None,
        "behind_m": None,
        "left_m": None,
        "right_m": None,
    }

    text = text.lower()

    # Find every distance followed by nearby words.
    pattern = r"(\d+(?:\.\d+)?)\s*(?:meter|meters)[^,.]*"

    matches = re.findall(pattern, text)

    # Instead of using only the numbers, split the sentence
    # around "and" so we can connect numbers to directions.
    parts = re.split(r"\band\b|,", text)

    for part in parts:

        distance = extract_distance(part)

        if distance is None:
            continue

        if "front" in part:
            result["front_m"] = distance

        if "behind" in part:
            result["behind_m"] = distance

        if "left" in part:
            result["left_m"] = distance

        if "right" in part:
            result["right_m"] = distance

    return result


def run_agent_2(json_data, yaml_path):

    # Open the YAML file
    with open(yaml_path, "r") as file:
        yaml_data = yaml.safe_load(file)

    # Get env_q and env_a
    env_questions = json_data.get("env_q", [])
    env_answers = json_data.get("env_a", [])

    # Go through each question and its matching answer
    for question, answer in zip(env_questions, env_answers):

        question_lower = question.lower()
        answer_lower = answer.lower()

        # --------------------------------------------------
        # INTERSECTION TYPE
        # --------------------------------------------------

        if "intersection" in question_lower and "type" in question_lower:

            if "4 way" in answer_lower or "four way" in answer_lower:
                yaml_data["environment"]["intersection_type"] = "four_way"

        # --------------------------------------------------
        # LANE COUNT
        # --------------------------------------------------

        elif "lane" in question_lower:

            # If the answer says the information is unavailable,
            # leave the YAML value as null.
            if (
                "not specified" in answer_lower
                or "not provided" in answer_lower
                or "information is not provided" in answer_lower
            ):
                yaml_data["environment"]["lane_count"] = None

            else:
                lane_count = extract_number(answer)

                if lane_count is not None:
                    yaml_data["environment"]["lane_count"] = lane_count

            # Save the original lane description
            yaml_data["environment"]["road_lane_description"] = answer

        # --------------------------------------------------
        # CROSSWALK
        # --------------------------------------------------

        elif "crosswalk" in question_lower:

            if (
                "no crosswalk" in answer_lower
                or answer_lower.strip() == "no."
            ):
                yaml_data["environment"]["road_features"]["crosswalk"]["present"] = False
                yaml_data["environment"]["road_features"]["crosswalk"]["distance_m"] = None

            elif (
                "not provided" in answer_lower
                or "not specified" in answer_lower
            ):
                pass

            elif "crosswalk" in answer_lower:

                yaml_data["environment"]["road_features"]["crosswalk"]["present"] = True

                # Only use the distance if it refers to the ego agent.
                if (
                    "ego agent" in answer_lower
                    and "surrounding agent" not in answer_lower
                ):
                    distance = extract_distance(answer)

                    if distance is not None:
                        yaml_data["environment"]["road_features"]["crosswalk"]["distance_m"] = distance

        # --------------------------------------------------
        # SPEED BUMP
        # --------------------------------------------------

        elif "speed bump" in question_lower:

            if (
                "no speed bump" in answer_lower
                or "no speed bumps" in answer_lower
                or answer_lower.strip() == "no."
            ):
                yaml_data["environment"]["road_features"]["speed_bump"]["present"] = False
                yaml_data["environment"]["road_features"]["speed_bump"]["distance_m"] = None

            elif (
                "not provided" in answer_lower
                or "not specified" in answer_lower
            ):
                pass

            elif "speed bump" in answer_lower:

                yaml_data["environment"]["road_features"]["speed_bump"]["present"] = True

                if "ego agent" in answer_lower:
                    distance = extract_distance(answer)

                    if distance is not None:
                        yaml_data["environment"]["road_features"]["speed_bump"]["distance_m"] = distance

        # --------------------------------------------------
        # TRAFFIC LIGHT
        # --------------------------------------------------

        elif "traffic light" in question_lower:

            if (
                "no traffic light" in answer_lower
                or "no traffic lights" in answer_lower
                or answer_lower.strip() == "no."
            ):
                yaml_data["environment"]["traffic_controls"]["traffic_light"]["present"] = False

            elif "traffic light" in answer_lower:

                yaml_data["environment"]["traffic_controls"]["traffic_light"]["present"] = True

                if "green" in answer_lower:
                    yaml_data["environment"]["traffic_controls"]["traffic_light"]["state"] = "green"

                elif "red" in answer_lower:
                    yaml_data["environment"]["traffic_controls"]["traffic_light"]["state"] = "red"

                elif "yellow" in answer_lower:
                    yaml_data["environment"]["traffic_controls"]["traffic_light"]["state"] = "yellow"

        # --------------------------------------------------
        # STOP SIGN
        # --------------------------------------------------

        elif "stop sign" in question_lower:

            if (
                "no stop sign" in answer_lower
                or "no stop signs" in answer_lower
                or answer_lower.strip() == "no."
            ):
                yaml_data["environment"]["traffic_controls"]["stop_sign"]["present"] = False

            elif "stop sign" in answer_lower:
                yaml_data["environment"]["traffic_controls"]["stop_sign"]["present"] = True

        # --------------------------------------------------
        # INTERSECTION CENTER
        # --------------------------------------------------

        elif "intersection center" in question_lower:

            distances = extract_intersection_center(answer)

            for direction, distance in distances.items():

                if distance is not None:
                    yaml_data["environment"]["intersection_center"][direction] = distance

    # Save the updated YAML
    with open(yaml_path, "w") as file:
        yaml.safe_dump(
            yaml_data,
            file,
            sort_keys=False
        )

    print("Agent 2 complete.")