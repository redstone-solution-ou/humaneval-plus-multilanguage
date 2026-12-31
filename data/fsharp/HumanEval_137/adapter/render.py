def render(case, args, expected):
    def number(value):
        if isinstance(value, str):
            return "(Text (" + L.str(value) + "))"
        if isinstance(value, float):
            return "(Float (" + L.float(value) + "))"
        return "(Integer (" + L.bigint(value) + "))"

    a, b = args
    result = L.none() if expected is None else L.some(number(expected))
    return "check " + str(case) + " " + number(a) + " " + number(b) + " (" + result + ")"
