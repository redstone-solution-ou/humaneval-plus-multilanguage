def render(case, args, expected) -> str:
    def arg(text):
        # Parenthesize negative literals so that F# parses them as arguments.
        return "(" + text + ")" if text.startswith("-") else text

    n = args[0]
    return "check " + str(case) + " " + arg(L.int64(n)) + " " + arg(L.int64(expected))
