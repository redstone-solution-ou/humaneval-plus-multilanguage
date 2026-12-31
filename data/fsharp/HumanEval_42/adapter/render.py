def render(case, args, expected) -> str:
    def int_list(values):
        # L.int64 refuses a float: the renderer never converts a value
        return L.list([L.int64(v) for v in values])

    return f"check {case} {int_list(args[0])} {int_list(expected)}"
