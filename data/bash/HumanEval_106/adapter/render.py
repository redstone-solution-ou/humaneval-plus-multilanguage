def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(args[0])]
    # The expected values can exceed 64 bits, so they are written as decimal strings.
    words.extend(L.str(str(value)) for value in expected)
    return " ".join(words)
