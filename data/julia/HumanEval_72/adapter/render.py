def render(case, args, expected):
    q, w = args
    if any(isinstance(x, float) for x in q):
        q_code = L.vector("Float64", [L.float(x) for x in q])
    else:
        q_code = L.vector("Int64", [L.int(x) for x in q])
    return f"check({case}, {q_code}, {L.int(w)}, {L.bool(expected)})"
