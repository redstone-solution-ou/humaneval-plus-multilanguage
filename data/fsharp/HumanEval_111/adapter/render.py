def render(case, args, expected) -> str:
    entries = [
        "(" + L.str(key) + ", " + L.int64(value) + ")"
        for key, value in expected.items()
    ]
    return "check " + str(case) + " " + L.str(args[0]) + " " + L.list(entries)
