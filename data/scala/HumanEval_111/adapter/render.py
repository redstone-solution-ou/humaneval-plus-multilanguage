def render(case, args, expected) -> str:
    entries = ", ".join(
        "(" + L.str(key) + ", " + L.long(value) + ")"
        for key, value in expected.items()
    )
    return (
        "check(" + L.int(case) + ", " + L.str(args[0])
        + ", Map[String, Long](" + entries + "))"
    )
