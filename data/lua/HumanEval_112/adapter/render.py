def render(case, args, expected) -> str:
    s, c = args
    result, is_palindrome = expected
    return "check({}, {}, {}, {}, {})".format(
        L.int(case),
        L.str(s),
        L.str(c),
        L.str(result),
        L.bool(is_palindrome),
    )
