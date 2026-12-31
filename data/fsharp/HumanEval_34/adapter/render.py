def render(case, args, expected) -> str:
    items = args[0]
    # The items of the argument select one element type for both lists.
    if not items:
        encode = L.int64
    elif all(isinstance(v, bool) for v in items):
        encode = L.bool
    elif any(isinstance(v, str) for v in items):
        encode = L.str
    elif any(isinstance(v, float) for v in items):
        encode = L.float
    elif any(v < -2**63 or v >= 2**63 for v in items):
        encode = L.bigint
    else:
        encode = L.int64

    def render_list(values):
        if not values:
            return "([] : int64 list)" if not items else "[]"
        return "[" + "; ".join(encode(v) for v in values) + "]"

    return f"check {case} {render_list(items)} {render_list(expected)}"
