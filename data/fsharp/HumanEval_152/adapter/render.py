def render(case, args, expected) -> str:
    def int_list(values):
        return L.list([L.int64(v) for v in values])

    game, guess = args
    return f"check {case} {int_list(game)} {int_list(guess)} {int_list(expected)}"
