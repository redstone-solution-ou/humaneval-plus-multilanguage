def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.str(args[0])]
    for letter, count in expected.items():
        words.append(L.str(letter))
        words.append(L.int(count))
    return " ".join(words)
