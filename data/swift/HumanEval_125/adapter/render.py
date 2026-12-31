def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        value = ".words([" + ", ".join(L.str(word) for word in expected) + "])"
    else:
        value = ".oddLetterCount(" + L.int(expected) + ")"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + value + ")"
