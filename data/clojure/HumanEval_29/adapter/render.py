def render(case, args, expected) -> str:
    def vec(items):
        return "[" + " ".join(L.str(s) for s in items) + "]"

    strings, prefix = args
    return f"(check {case} {vec(strings)} {L.str(prefix)} {vec(expected)})"
