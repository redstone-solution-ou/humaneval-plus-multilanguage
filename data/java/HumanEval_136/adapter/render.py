def render(case, args, expected) -> str:
    def optional(value):
        return L.null() if value is None else L.long(value)

    numbers = "new long[] {" + ", ".join(L.long(n) for n in args[0]) + "}"
    largest_negative, smallest_positive = expected
    return "check({}, {}, {}, {})".format(
        L.int(case), numbers, optional(largest_negative), optional(smallest_positive)
    )
