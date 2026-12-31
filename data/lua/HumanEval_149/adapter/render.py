def render(case, args, expected) -> str:
    def str_list(values):
        return "{" + ", ".join(L.str(v) for v in values) + "}"

    (lst,) = args
    return f"check({L.int(case)}, {str_list(lst)}, {str_list(expected)})"
