def render(case, args, expected):
    planet1, planet2 = args
    items = L.array("const char *", [L.str(s) for s in expected])
    return (
        f"test_check({case}, {L.str(planet1)}, {L.str(planet2)}, "
        f"{items}, {L.int(len(expected))})"
    )
