def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    (lst,) = args
    return f"check({L.int(case)}, {str_list(lst)}, {str_list(expected)})"
