def render(case, args, expected) -> str:
    # The integers can exceed 64 bits, so they are written as quoted decimal words.
    def big(value):
        return L.str(str(int(value)))

    x, y = args
    return " ".join(["check", L.int(case), big(x), big(y), big(expected)])
