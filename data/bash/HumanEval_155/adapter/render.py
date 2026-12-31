def render(case, args, expected) -> str:
    # The number can exceed 64 bits, so it is written as a word of its decimal digits.
    words = ["check", L.int(case), L.str(str(args[0]))]
    words.extend(L.int(count) for count in expected)
    return " ".join(words)
