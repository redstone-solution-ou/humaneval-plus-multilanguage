def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    (strings,) = args
    return f"check({L.int(case)}, {str_list(strings)}, {str_list(expected)})"
