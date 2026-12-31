def render(case, args, expected) -> str:
    words = args[0]
    parts = ["check", L.int(case), L.str(expected)]
    parts.extend(L.str(word) for word in words)
    return " ".join(parts)
