def render(case, args, expected) -> str:
    numbers, threshold = args
    items = ", ".join(L.double(x) for x in numbers)
    return (
        f"check({case}, new double[] {{{items}}}, "
        f"{L.double(threshold)}, {L.bool(expected)})"
    )
