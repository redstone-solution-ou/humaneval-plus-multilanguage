def render(case, args, expected) -> str:
    a, h = args
    words = [L.float(float(v)) for v in (expected, a, h)]
    return "check " + str(case) + " " + " ".join(words)
