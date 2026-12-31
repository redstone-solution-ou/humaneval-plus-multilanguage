def render(case, args, expected) -> str:
    values = [*args, expected]
    return "check " + str(case) + " " + " ".join("(" + L.float(float(v)) + ")" for v in values)
