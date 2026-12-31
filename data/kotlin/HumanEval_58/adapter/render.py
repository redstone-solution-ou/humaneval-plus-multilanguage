def render(case, args, expected) -> str:
    def longs(values):
        return "listOf<Long>(" + ", ".join(L.long(v) for v in values) + ")"

    l1, l2 = args
    return f"check({L.int(case)}, {longs(l1)}, {longs(l2)}, {longs(expected)})"
