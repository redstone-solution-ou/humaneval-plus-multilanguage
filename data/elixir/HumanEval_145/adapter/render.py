def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    nums = args[0]
    return f"check({L.int(case)}, {int_list(nums)}, {int_list(expected)})"
