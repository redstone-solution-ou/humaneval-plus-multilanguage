def render(case, args, expected) -> str:
    def vec(items):
        if not items:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    arr, k = args
    return f"check({L.int(case)}, {vec(arr)}, {L.num(k)}, {vec(expected)})"
