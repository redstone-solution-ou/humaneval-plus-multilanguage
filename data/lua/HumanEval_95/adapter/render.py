def render(case, args, expected):
    def scalar(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        if isinstance(value, float):
            return L.float(value)
        return L.str(value)

    items = ", ".join(
        "[" + scalar(key) + "] = " + scalar(value) for key, value in args[0].items()
    )
    return "check(" + str(case) + ", {" + items + "}, " + L.bool(expected) + ")"
