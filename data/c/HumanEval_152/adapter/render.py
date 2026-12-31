def render(case, args, expected) -> str:
    game, guess = args

    def arr(values):
        return L.array("int64_t", [L.int(v) for v in values])

    return (
        f"test_check({case}, {arr(game)}, {arr(guess)}, {L.int(len(game))}, "
        f"{arr(expected)}, {L.int(len(expected))})"
    )
