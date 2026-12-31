def render(case, args, expected) -> str:
    def strings(values):
        return "[" + " ".join(L.str(v) for v in values) + "]"

    return "(check " + L.int(case) + " " + strings(args[0]) + " " + strings(expected) + ")"
