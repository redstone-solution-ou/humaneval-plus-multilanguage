def render(case, args, expected) -> str:
    def vec(items):
        return "[" + " ".join(L.int(int(x)) for x in items) + "]"

    return "(check " + str(case) + " " + vec(args[0]) + " " + vec(expected) + ")"
