def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = ", ".join(L.str(p) for p in expected)
    return (
        f"check(t, {L.int(case)}, {L.str(planet1)}, {L.str(planet2)}, "
        f"[]string{{{items}}})"
    )
