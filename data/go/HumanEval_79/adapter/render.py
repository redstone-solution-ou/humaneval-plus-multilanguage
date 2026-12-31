def render(case, args, expected) -> str:
    decimal = L.str(str(int(args[0])))
    return f"check(t, {L.int(case)}, {decimal}, {L.str(expected)})"
