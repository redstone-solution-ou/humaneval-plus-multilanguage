def render(case, args, expected) -> str:
    lst = args[0]
    items = L.array("int64_t", [L.int(x) for x in lst])
    return f"test_check({case}, {items}, {len(lst)}, {L.int(expected)})"
