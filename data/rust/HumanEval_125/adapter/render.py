def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        items = ", ".join(L.string(word) for word in expected)
        result = "SplitResult::Words(vec![" + items + "])"
    else:
        result = "SplitResult::Count(" + L.int(expected) + ")"
    return "check(" + str(case) + ", " + L.str(args[0]) + ", " + result + ")"
