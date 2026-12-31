def render(case, args, expected) -> str:
    operations = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + operations + ", " + L.bool(expected) + ")"
