def render(case, args, expected) -> str:
    words = ", ".join(L.str(w) for w in args[0])
    return f"Check({L.int(case)}, new string[] {{ {words} }}, {L.str(expected)})"
