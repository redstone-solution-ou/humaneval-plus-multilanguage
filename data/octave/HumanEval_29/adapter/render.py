def render(case, args, expected) -> str:
    def strs(items):
        return L.cell([L.str(s) for s in items])

    strings, prefix = args
    first = L.str(strings) if isinstance(strings, str) else strs(strings)
    return f"check({L.num(case)}, {first}, {L.str(prefix)}, {strs(expected)})"
