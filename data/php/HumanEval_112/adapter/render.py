def render(case, args, expected) -> str:
    s, c = args
    text, is_palindrome = expected
    return "test_check(%s, %s, %s, [%s, %s])" % (
        L.int(case),
        L.str(s),
        L.str(c),
        L.str(text),
        L.bool(is_palindrome),
    )
