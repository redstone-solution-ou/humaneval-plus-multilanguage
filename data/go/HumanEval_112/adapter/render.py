def render(case, args, expected) -> str:
    s, c = args
    result, palindrome = expected
    return "check(t, " + ", ".join([
        L.int(case),
        L.str(s),
        L.str(c),
        L.str(result),
        L.bool(palindrome),
    ]) + ")"
