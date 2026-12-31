def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(expected)]
    # The items can exceed 64 bits, so they are written as decimal strings.
    words.extend(L.str(str(value)) for value in args[0])
    return " ".join(words)
