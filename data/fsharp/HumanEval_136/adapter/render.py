def render(case, args, expected):
    def option(value):
        if value is None:
            return "None"
        return "(Some (" + L.int64(value) + "))"

    numbers = "[" + "; ".join("(" + L.int64(n) + ")" if n < 0 else L.int64(n) for n in args[0]) + "]"
    result = "(" + ", ".join(option(v) for v in expected) + ")"
    return "check " + str(case) + " " + numbers + " " + result
