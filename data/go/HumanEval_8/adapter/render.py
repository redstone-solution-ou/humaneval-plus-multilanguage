def render(case, args, expected) -> str:
    numbers = "[]int{" + ", ".join(L.int(n) for n in args[0]) + "}"
    want_sum, want_product = expected
    return f"check(t, {case}, {numbers}, {L.int(want_sum)}, {L.int(want_product)})"
