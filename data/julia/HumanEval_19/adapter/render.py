def render(case, args, expected) -> str:
    (numbers,) = args
    return f"check({case}, {L.str(numbers)}, {L.str(expected)})"
