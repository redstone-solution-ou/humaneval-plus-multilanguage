def render(case, args, expected):
    def arr(values):
        items = [L.int(v) for v in values]
        return f"{L.array('int64_t', items)}, {len(items)}"

    return f"test_check({case}, {arr(args[0])}, {arr(expected)})"
