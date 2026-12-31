def render(case, args, expected):
    # Negative literals need parentheses as function arguments in Haskell.
    return "check %d (%s) %s" % (case, L.int(args[0]), L.bool(expected))
