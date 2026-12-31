def render(case, args, expected) -> str:
    def lit(value):
        text = L.int64(value)
        # A negative literal needs parentheses as a curried argument.
        return "(" + text + ")" if text.startswith("-") else text

    n, x, y = args
    return "check " + " ".join([str(case), lit(n), lit(x), lit(y), lit(expected)])
