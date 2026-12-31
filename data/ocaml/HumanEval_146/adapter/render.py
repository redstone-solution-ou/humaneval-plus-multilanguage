def render(case, args, expected):
    nums = L.list([L.int(x) for x in args[0]])
    return f"check {case} {nums} {wrap(L.int(expected))}"


def wrap(text):
    return text if text.startswith("(") else f"({text})"
