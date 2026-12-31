def render(case, args, expected) -> str:
    operations = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return f"check({L.int(case)}, {operations}, {L.bool(expected)})"
