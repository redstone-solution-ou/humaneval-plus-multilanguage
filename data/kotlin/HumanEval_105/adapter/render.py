def render(case, args, expected) -> str:
    arr = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    exp = "listOf<String>(" + ", ".join(L.str(s) for s in expected) + ")"
    return f"check({L.int(case)}, {arr}, {exp})"
