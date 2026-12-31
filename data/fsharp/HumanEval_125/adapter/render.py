def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        result = "Words " + L.list([L.str(word) for word in expected])
    else:
        result = "Count " + L.int64(expected)
    return f"check {case} {L.str(args[0])} ({result})"
