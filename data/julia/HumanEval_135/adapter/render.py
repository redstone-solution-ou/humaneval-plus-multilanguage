def render(case, args, expected) -> str:
    arr = args[0]
    if any(isinstance(x, float) for x in arr):
        vec = L.vector("Float64", [L.float(x) for x in arr])
    else:
        vec = L.vector("Int64", [L.int(x) for x in arr])
    return f"check({case}, {vec}, {L.int(expected)})"
