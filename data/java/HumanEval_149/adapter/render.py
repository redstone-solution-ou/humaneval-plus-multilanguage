def render(case, args, expected) -> str:
    def str_list(values):
        return "List.of(" + ", ".join(L.str(v) for v in values) + ")"

    return f"check({case}, {str_list(args[0])}, {str_list(expected)})"
