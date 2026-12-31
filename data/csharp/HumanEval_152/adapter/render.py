def render(case, args, expected) -> str:
    def arr(values):
        return "[" + ", ".join(L.long(v) for v in values) + "]"

    game, guess = args
    return f"Test.Check({L.int(case)}, {arr(game)}, {arr(guess)}, {arr(expected)})"
