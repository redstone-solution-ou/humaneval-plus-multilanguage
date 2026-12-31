def render(case, args, expected) -> str:
    def strings(items):
        return "List.of(" + ", ".join(L.str(s) for s in items) + ")"

    return "check(%d, %s, %s, %s)" % (
        case,
        strings(args[0]),
        strings(args[1]),
        strings(expected),
    )
