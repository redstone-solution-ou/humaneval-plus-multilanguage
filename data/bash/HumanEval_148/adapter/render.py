def render(case, args, expected) -> str:
    planet1, planet2 = args
    words = ["check", str(case), L.str(planet1), L.str(planet2)]
    words.extend(L.str(planet) for planet in expected)
    return " ".join(words)
