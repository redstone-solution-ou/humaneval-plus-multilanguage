def render(case, args, expected) -> str:
    def strings(items):
        return "[" + " ".join(L.str(item) for item in items) + "]"

    return "(check " + L.int(case) + " " + strings(args[0]) + " " + strings(expected) + ")"
