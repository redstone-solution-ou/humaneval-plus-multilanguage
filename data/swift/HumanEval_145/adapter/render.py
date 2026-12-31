def render(case, args, expected):
    def int_array(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return f"check({case}, {int_array(args[0])}, {int_array(expected)})"
