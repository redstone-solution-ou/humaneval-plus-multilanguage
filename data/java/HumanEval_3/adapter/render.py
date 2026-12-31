def render(case, args, expected) -> str:
    operations = "List.<Long>of(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return f"check({case}, {operations}, {L.bool(expected)})"
