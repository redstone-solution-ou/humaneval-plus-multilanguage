def render(case, args, expected):
    is_count = not isinstance(expected, (list, tuple))
    count = expected if is_count else 0
    words = [] if is_count else expected
    parts = [
        str(case),
        L.str(args[0]),
        L.bool(is_count),
        L.int(count),
        L.array("const char *", [L.str(w) for w in words]),
        str(len(words)),
    ]
    return "test_check(" + ", ".join(parts) + ")"
