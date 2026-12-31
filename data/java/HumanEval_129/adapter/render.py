def render(case, args, expected) -> str:
    grid, k = args

    def items(values):
        return "{" + ", ".join(L.long(v) for v in values) + "}"

    rows = "{" + ", ".join(items(row) for row in grid) + "}"
    return (
        f"check({L.int(case)}, new long[][] {rows}, "
        f"{L.long(k)}, new long[] {items(expected)})"
    )
