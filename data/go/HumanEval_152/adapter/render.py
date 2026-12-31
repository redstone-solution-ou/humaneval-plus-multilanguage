def render(case, args, expected):
    def ints(values):
        return "[]int{" + ", ".join(L.int(v) for v in values) + "}"

    game, guess = args
    return f"check(t, {L.int(case)}, {ints(game)}, {ints(guess)}, {ints(expected)})"
