def render(case, args, expected) -> str:
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    game, guess = args
    return f"check({L.int(case)}, {ints(game)}, {ints(guess)}, {ints(expected)})"
