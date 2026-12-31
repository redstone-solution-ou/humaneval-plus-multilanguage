def render(case, args, expected) -> str:
    numbers, threshold = args
    items = ", ".join(L.float(x) for x in numbers)
    return f"test_check({L.int(case)}, [{items}], {L.float(threshold)}, {L.bool(expected)})"
