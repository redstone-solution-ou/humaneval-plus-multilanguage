def render(case, args, expected) -> str:
    # int() only normalizes a bool to the integer 0 or 1 that it equals.
    return f"check({L.int(case)}, {L.int(int(args[0]))}, {L.int(int(expected))})"
