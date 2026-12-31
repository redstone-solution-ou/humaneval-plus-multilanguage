def render(case, args, expected) -> str:
    entries = ", ".join(
        "[" + L.str(key) + ", " + L.int(value) + "]" for key, value in expected.items()
    )
    return (
        "check(" + L.int(case) + ", " + L.str(args[0])
        + ", new Map<string, number>([" + entries + "]))"
    )
