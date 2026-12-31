def render(case, args, expected) -> str:
    def int64_arg(value):
        text = L.int64(value)
        return "(" + text + ")" if text.startswith("-") else text

    return "check {} {} {}".format(L.int(case), int64_arg(args[0]), int64_arg(expected))
