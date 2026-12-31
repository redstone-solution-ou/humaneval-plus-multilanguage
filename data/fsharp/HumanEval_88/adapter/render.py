def render(case, args, expected) -> str:
    def int64_array(values):
        return L.array([L.int64(int(v)) for v in values])

    return f"check {case} {int64_array(args[0])} {int64_array(expected)}"
