def render(case, args, expected) -> str:
    entries = ", ".join(
        "Map.entry(" + L.str(k) + ", " + L.long(v) + ")" for k, v in expected.items()
    )
    return "check(" + str(case) + ", " + L.str(args[0]) + ", Map.ofEntries(" + entries + "))"
