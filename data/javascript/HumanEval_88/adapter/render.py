def render(case, args, expected) -> str:
    def bigint_list(values):
        return "[" + ", ".join(L.bigint(int(v)) for v in values) + "]"

    return f"check({L.int(case)}, {bigint_list(args[0])}, {bigint_list(expected)})"
