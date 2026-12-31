def render(case, args, expected) -> str:
    def pair(interval):
        return "(" + ", ".join(L.int64(value) for value in interval) + ")"

    return f"check {case} {pair(args[0])} {pair(args[1])} {L.str(expected)}"
