def render(case, args, expected) -> str:
    arr = "List(" + ", ".join(L.double(v) for v in args[0]) + ")"
    return f"check({L.int(case)}, {arr}, {L.long(expected)})"
