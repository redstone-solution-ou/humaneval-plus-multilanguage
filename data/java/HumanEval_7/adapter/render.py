def render(case, args, expected) -> str:
    def str_list(items):
        return "List.of(" + ", ".join(L.str(s) for s in items) + ")"

    strings, substring = args
    return (
        f"check({case}, {str_list(strings)}, "
        f"{L.str(substring)}, {str_list(expected)})"
    )
