def render(case, args, expected) -> str:
    items = args[0]
    array = L.array("int64_t", [L.int(x) for x in items])
    return f"test_check({case}, {array}, {len(items)}, {L.bool(expected)})"
