def render(case, args, expected) -> str:
    items = ", ".join(
        "(" + L.str(k) + ", " + L.int(v) + ")" for k, v in expected.items()
    )
    return "check(" + str(case) + ", " + L.str(args[0]) + ", &[" + items + "])"
