def render(case, args, expected) -> str:
    xs = "List(" + ", ".join(L.long(v) for v in args[0]) + ")"
    return f"check({case}, {xs}, {L.double(expected)})"
