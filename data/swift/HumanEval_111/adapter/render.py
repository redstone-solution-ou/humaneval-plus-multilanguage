def render(case, args, expected) -> str:
    if expected:
        items = ", ".join(
            f"{L.str(key)}: {L.int(value)}" for key, value in expected.items()
        )
    else:
        items = ":"
    return f"check({L.int(case)}, {L.str(args[0])}, [{items}])"
