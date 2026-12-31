def render(case, args, expected) -> str:
    number, need, remaining = args
    params = ", ".join(L.int(v) for v in (case, number, need, remaining))
    result = "{" + ", ".join(L.int(v) for v in expected) + "}"
    return f"check({params}, {result})"
