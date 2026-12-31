def render(case, args, expected) -> str:
    x, y = args
    values = [x, y, expected]
    return "check " + str(case) + " " + " ".join("(" + L.int(int(v)) + ")" for v in values)
