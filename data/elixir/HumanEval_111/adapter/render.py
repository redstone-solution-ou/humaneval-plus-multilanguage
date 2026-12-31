def render(case, args, expected) -> str:
    items = ", ".join(
        L.str(key) + " => " + L.int(value) for key, value in expected.items()
    )
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", %{" + items + "})"
