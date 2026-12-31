def render(case, args, expected) -> str:
    lst, x = args
    rows = [L.vector("Int64", [L.int(v) for v in row]) for row in lst]
    lst_text = L.vector("Vector{Int64}", rows)
    pairs = ["(" + ", ".join(L.int(v) for v in pair) + ")" for pair in expected]
    expected_text = L.vector("Tuple{Int64, Int64}", pairs)
    return f"check({case}, {lst_text}, {L.int(x)}, {expected_text})"
