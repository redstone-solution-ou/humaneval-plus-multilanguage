def render(case, args, expected) -> str:
    def big_list(values):
        # int() only turns a bool into the integer 0 or 1 that it represents.
        return "[" + ", ".join(L.bigint(int(v)) for v in values) + "]"

    return f"check({L.int(case)}, {big_list(args[0])}, {big_list(expected)})"
