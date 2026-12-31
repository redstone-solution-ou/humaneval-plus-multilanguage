def render(case, args, expected) -> str:
    def str_list(items):
        return "new List<string> { " + ", ".join(L.str(s) for s in items) + " }" if items else "new List<string>()"

    strings, substring = args
    return f"Test.Check({case}, {str_list(strings)}, {L.str(substring)}, {str_list(expected)})"
