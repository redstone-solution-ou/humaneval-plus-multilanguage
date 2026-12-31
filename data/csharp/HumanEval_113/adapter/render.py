def render(case, args, expected) -> str:
    def str_list(items):
        return "new List<string> { " + ", ".join(L.str(s) for s in items) + " }"

    return f"Check({case}, {str_list(args[0])}, {str_list(expected)})"
