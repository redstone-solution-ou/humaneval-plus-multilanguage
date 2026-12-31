def render(case, args, expected) -> str:
    values = args[0]
    is_float = any(isinstance(v, float) for v in list(values) + list(expected))
    kind = "Double" if is_float else "Long"
    encode = L.double if is_float else L.long

    def render_list(items):
        return "listOf<" + kind + ">(" + ", ".join(encode(v) for v in items) + ")"

    return "check(" + L.int(case) + ", " + render_list(values) + ", " + render_list(expected) + ")"
