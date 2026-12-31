def render(case, args, expected):
    def longs(values):
        if not values:
            return "emptyList<Long>()"
        return "listOf(" + ", ".join(L.long(v) for v in values) + ")"

    (x,) = args
    return f"check({case}, {longs(x)}, {longs(expected)})"
