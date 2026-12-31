def render(case, args, expected) -> str:
    arr = "[" + ", ".join(L.double(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {arr}, {L.int(expected)})"
