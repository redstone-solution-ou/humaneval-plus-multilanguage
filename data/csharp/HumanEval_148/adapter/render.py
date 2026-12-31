def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = ", ".join(L.str(x) for x in expected)
    return "Check(%d, %s, %s, new string[] { %s })" % (
        case, L.str(planet1), L.str(planet2), items)
