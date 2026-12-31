def render(case, args, expected):
    def array(values):
        items = [L.int(v) for v in values]
        return f"{L.array('int64_t', items)}, {len(items)}"

    return f"test_check({case}, {array(args[0])}, {array(expected)})"
