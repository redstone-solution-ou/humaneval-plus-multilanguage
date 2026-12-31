def render(case, args, expected) -> str:
    grid, capacity = args
    words = ["check", str(case), L.int(expected), L.int(capacity)]
    for row in grid:
        words.append(L.str(" ".join(str(cell) for cell in row)))
    return " ".join(words)
