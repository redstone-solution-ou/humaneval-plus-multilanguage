def render(case, args, expected) -> str:
    def arr(values):
        return "new long[] {" + ", ".join(L.long(v) for v in values) + "}"

    game, guess = args
    return f"check({L.int(case)}, {arr(game)}, {arr(guess)}, {arr(expected)})"
