def render(case, args, expected) -> str:
    def arr(values):
        return L.array("int64_t", [L.int(v) for v in values])

    (l,) = args
    return f"test_check({case}, {arr(l)}, {len(l)}, {arr(expected)}, {len(expected)})"
