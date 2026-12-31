def render(case, args, expected):
    items = ", ".join(
        "[" + L.str(k) + "] = " + L.long(v) for k, v in expected.items()
    )
    return (
        "Test.Check(" + L.int(case) + ", " + L.str(args[0])
        + ", new Dictionary<string, long> { " + items + " })"
    )
