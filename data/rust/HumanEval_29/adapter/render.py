def render(case, args, expected) -> str:
    def str_slice(items):
        return "&[" + ", ".join(L.str(s) for s in items) + "]"

    strings, prefix = args
    return f"check({case}, {str_slice(strings)}, {L.str(prefix)}, {str_slice(expected)})"
