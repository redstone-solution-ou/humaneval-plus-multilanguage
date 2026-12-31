def render(case, args, expected) -> str:
    planet1, planet2 = args
    items = ", ".join(L.str(item) for item in expected)
    return (
        f"test_check({case}, {L.str(planet1)}, {L.str(planet2)}, "
        f"std::vector<std::string>{{{items}}})"
    )
