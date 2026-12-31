def render(case, args, expected) -> str:
    def int_list(values):
        # L.int writes a bool as 0 or 1 and refuses a float.
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    l1, l2 = args
    return f"check({L.int(case)}, {int_list(l1)}, {int_list(l2)}, {int_list(expected)})"
