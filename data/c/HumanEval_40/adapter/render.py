def render(case, args, expected):
    l = args[0]
    items = [L.int(x) for x in l]
    return f"test_check({case}, {L.array('int64_t', items)}, {len(l)}, {L.bool(expected)})"
