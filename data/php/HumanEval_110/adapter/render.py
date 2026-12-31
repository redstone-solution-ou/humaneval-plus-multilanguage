def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    lst1, lst2 = args
    return f"test_check({L.int(case)}, {int_list(lst1)}, {int_list(lst2)}, {L.str(expected)})"
