def render(case, args, expected) -> str:
    grid, k = args

    def words(values):
        return L.str(" ".join(L.int(v) for v in values))

    parts = ["check", str(case), words(expected)]
    parts.extend(words(row) for row in grid)
    parts.append(L.int(k))
    return " ".join(parts)
