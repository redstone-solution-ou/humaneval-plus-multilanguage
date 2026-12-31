def render(case, args, expected) -> str:
    # int() only normalizes the Python bools (False/True) to the integers 0/1.
    return f"check({case}, {L.int(int(args[0]))}, {L.int(int(expected))})"
