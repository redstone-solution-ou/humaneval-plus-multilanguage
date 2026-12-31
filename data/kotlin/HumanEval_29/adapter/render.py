def render(case, args, expected) -> str:
    def str_list(items):
        if not items:
            return "emptyList<String>()"
        return "listOf(" + ", ".join(L.str(s) for s in items) + ")"

    strings, prefix = args
    return f"check({L.int(case)}, {str_list(strings)}, {L.str(prefix)}, {str_list(expected)})"
