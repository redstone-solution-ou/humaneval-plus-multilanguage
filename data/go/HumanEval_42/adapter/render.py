def render(case, args, expected) -> str:
    values = args[0]
    is_float = any(isinstance(x, float) for x in list(values) + list(expected))

    def items(xs):
        if is_float:
            return "[]float64{" + ", ".join(L.float(float(x)) for x in xs) + "}"
        return "[]int{" + ", ".join(L.int(int(x)) for x in xs) + "}"

    return f"check(t, {case}, {items(values)}, {items(expected)})"
