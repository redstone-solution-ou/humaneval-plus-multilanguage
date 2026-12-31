def render(case, args, expected) -> str:
    def array(values):
        if not values:
            return "new long[0]"
        return "new long[] { " + ", ".join(L.long(v) for v in values) + " }"

    return f"Check({L.int(case)}, {array(args[0])}, {array(expected)})"
