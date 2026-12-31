def render(case, args, expected) -> str:
    nums = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({case}, {nums}, {L.int(expected)})"
