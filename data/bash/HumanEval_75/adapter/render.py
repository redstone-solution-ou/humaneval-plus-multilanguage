def render(case, args, expected) -> str:
    return "check {} {} {}".format(
        L.int(case), L.int(args[0]), "true" if expected else "false"
    )
