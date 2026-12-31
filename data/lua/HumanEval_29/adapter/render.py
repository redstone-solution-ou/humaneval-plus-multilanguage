def render(case, args, expected) -> str:
    def strs(items):
        return "{" + ", ".join(L.str(item) for item in items) + "}"

    strings, prefix = args
    first = L.str(strings) if isinstance(strings, str) else strs(strings)
    return f"check({L.int(case)}, {first}, {L.str(prefix)}, {strs(expected)})"
