def render(case, args, expected) -> str:
    text = L.str(args[0])
    items = ", ".join(
        "[" + L.str(key) + "] = " + L.int(value) for key, value in expected.items()
    )
    return "check(" + L.int(case) + ", " + text + ", {" + items + "})"
