def render(case, args, expected) -> str:
    def vec(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    return "(check " + L.int(case) + " " + vec(args[0]) + " " + vec(expected) + ")"
