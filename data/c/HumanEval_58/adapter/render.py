def render(case, args, expected) -> str:
    def arr(values):
        items = [L.int(v) for v in values]
        return f"{L.array('int64_t', items)}, {len(items)}"

    l1, l2 = args
    return f"test_check({case}, {arr(l1)}, {arr(l2)}, {arr(expected)})"
