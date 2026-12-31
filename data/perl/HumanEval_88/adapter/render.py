def render(case, args, expected) -> str:
    def int_list(values):
        # int() only turns a bool into the integer 0 or 1 of the int64 type.
        return "[" + ", ".join(L.int(int(v)) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), int_list(args[0]), int_list(expected)]) + ")"
