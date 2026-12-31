def render(case, args, expected):
    def str_list(values):
        return "{" + ", ".join(L.str(value) for value in values) + "}"

    return f"check({L.int(case)}, {str_list(args[0])}, {str_list(expected)})"
