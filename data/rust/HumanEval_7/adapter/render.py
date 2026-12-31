def render(case, args, expected) -> str:
    strings, substring = args

    def str_slice(items):
        return "&[" + ", ".join(L.str(s) for s in items) + "]"

    return f"check({case}, {str_slice(strings)}, {L.str(substring)}, {str_slice(expected)})"
