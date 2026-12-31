def render(case, args, expected):
    numbers = args[0]
    is_float = any(isinstance(v, float) for v in list(numbers) + list(expected))

    def render_list(values):
        if is_float:
            name, items = "double", [L.double(float(v)) for v in values]
        else:
            name, items = "long", [L.long(int(v)) for v in values]
        if not items:
            return "new List<" + name + ">()"
        return "new List<" + name + "> { " + ", ".join(items) + " }"

    return "Check(" + str(case) + ", " + render_list(numbers) + ", " + render_list(expected) + ")"
