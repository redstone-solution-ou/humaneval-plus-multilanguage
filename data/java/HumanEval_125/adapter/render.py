def render(case, args, expected):
    if isinstance(expected, (list, tuple)):
        words = ", ".join(L.str(word) for word in expected)
        result = "new Solution.Words(List.of(" + words + "))"
    else:
        result = "new Solution.OddLetterCount(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + result + ")"
