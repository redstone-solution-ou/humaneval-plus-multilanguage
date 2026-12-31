def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    l1, l2 = args
    return f"test_check({L.int(case)}, {int_list(l1)}, {int_list(l2)}, {int_list(expected)})"
