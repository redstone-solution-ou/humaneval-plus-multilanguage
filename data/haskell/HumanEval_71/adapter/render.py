def render(case, args, expected) -> str:
    values = [*args, expected]
    parts = ["(" + L.double(float(v)) + ")" for v in values]
    return "check " + str(case) + " " + " ".join(parts)
