def render(case, args, expected):
    def strings(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    return f"check {L.int(case)} {strings(args[0])} {strings(expected)}"
