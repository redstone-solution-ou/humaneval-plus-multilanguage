def render(case, args, expected) -> str:
    def str_list(items):
        return "List(" + ", ".join(L.str(s) for s in items) + ")"

    return "check(" + str(case) + ", " + str_list(args[0]) + ", " + str_list(expected) + ")"
