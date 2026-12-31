def render(case, args, expected) -> str:
    arr = "new long[]{" + ", ".join(L.long(v) for v in args[0]) + "}"
    names = "List.of(" + ", ".join(L.str(s) for s in expected) + ")"
    return f"check({case}, {arr}, {names})"
