def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    return "check(" + L.int(case) + ", " + str_list(args[0]) + ", " + str_list(expected) + ")"
