def render(case, args, expected) -> str:
    words = ", ".join(L.str(w) for w in expected)
    array = "new string[] { " + words + " }" if expected else "new string[] { }"
    return f"Check({case}, {L.str(args[0])}, {array})"
