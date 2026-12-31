def render(case, args, expected) -> str:
    def longs(values):
        return "listOf<Long>(" + ", ".join(L.long(v) for v in values) + ")"

    return f"check({L.int(case)}, {longs(args[0])}, {longs(expected)})"
