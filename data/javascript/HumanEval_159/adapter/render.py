def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.int(value) for value in expected)
    return f"check({L.int(case)}, {L.int(number)}, {L.int(need)}, {L.int(remaining)}, [{items}])"
