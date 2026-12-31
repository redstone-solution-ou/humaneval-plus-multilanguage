def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.int(v) for v in expected)
    return (
        f"check({L.int(case)}, {L.int(number)}, {L.int(need)}, "
        f"{L.int(remaining)}, [{items}])"
    )
