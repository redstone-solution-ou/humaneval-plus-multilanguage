def render(case, args, expected) -> str:
    s, c = args
    text, is_palindrome = expected
    return (
        f"check({L.int(case)}, {L.str(s)}, {L.str(c)}, "
        f"new Solution.Result({L.str(text)}, {L.bool(is_palindrome)}))"
    )
