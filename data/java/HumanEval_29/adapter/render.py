def render(case, args, expected) -> str:
    def str_list(items):
        return "List.of(" + ", ".join(L.str(s) for s in items) + ")"

    strings, prefix = args
    return f"check({case}, {str_list(strings)}, {L.str(prefix)}, {str_list(expected)})"
