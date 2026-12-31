def render(case, args, expected) -> str:
    # int() writes a Python bool as the integer 0 or 1.
    nums = "[" + ", ".join(L.int(int(v)) for v in args[0]) + "]"
    return f"check({case}, {nums}, {L.int(int(expected))})"
