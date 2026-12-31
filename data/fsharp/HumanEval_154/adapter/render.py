def render(case, args, expected) -> str:
    word, pattern = args
    return "check {} {} {} {}".format(
        L.int(case), L.str(word), L.str(pattern), L.bool(expected)
    )
