def render(case, args, expected) -> str:
    def array(values):
        return "new long[] {" + ", ".join(L.long(v) for v in values) + "}"

    return f"check({L.int(case)}, {array(args[0])}, {array(expected)})"
