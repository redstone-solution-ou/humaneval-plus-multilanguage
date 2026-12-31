def render(case, args, expected) -> str:
    words = L.vector("String", [L.str(word) for word in args[0]])
    result = L.vector("String", [L.str(word) for word in expected])
    return f"check({case}, {words}, {result})"
