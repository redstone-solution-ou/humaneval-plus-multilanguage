def render(case, args, expected) -> str:
    def value(v):
        if isinstance(v, str):
            return "Value::Str(" + L.string(v) + ")"
        if isinstance(v, float):
            return "Value::Float(" + L.float(v) + ")"
        if isinstance(v, int):
            return "Value::Int(" + L.int(v) + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    items = ", ".join(
        "(" + L.string(k) + ", " + value(v) + ")" for k, v in args[0].items()
    )
    return "check(" + str(case) + ", HashMap::from([" + items + "]), " + L.bool(expected) + ")"
