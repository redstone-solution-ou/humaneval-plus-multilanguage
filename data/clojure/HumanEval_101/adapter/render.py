def render(case, args, expected) -> str:
    words = " ".join(L.str(word) for word in expected)
    return f"(check {case} {L.str(args[0])} [{words}])"
