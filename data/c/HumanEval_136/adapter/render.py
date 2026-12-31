def render(case, args, expected):
    lst = args[0]

    def optional(value):
        if value is None:
            return L.bool(False) + ", " + L.int(0)
        return L.bool(True) + ", " + L.int(value)

    parts = [
        str(case),
        L.array("int64_t", [L.int(x) for x in lst]),
        L.int(len(lst)),
        optional(expected[0]),
        optional(expected[1]),
    ]
    return "test_check(" + ", ".join(parts) + ")"
