def render(case, args, expected):
    def value(v):
        if v is None:
            return "Value::Null"
        if isinstance(v, bool):
            return "Value::Bool(" + L.bool(v) + ")"
        if isinstance(v, int):
            return "Value::Int(" + L.int(v) + ")"
        if isinstance(v, float):
            return "Value::Float(" + L.float(v) + ")"
        if isinstance(v, str):
            return "Value::Str(" + L.string(v) + ")"
        if isinstance(v, (list, tuple)):
            return "Value::List(vec![" + ", ".join(value(x) for x in v) + "])"
        if isinstance(v, dict):
            pairs = ", ".join("(" + value(k) + ", " + value(x) + ")" for k, x in v.items())
            return "Value::Dict(vec![" + pairs + "])"
        raise TypeError("unsupported value: " + repr(v))

    values = ", ".join(value(v) for v in args[0])
    result = ", ".join(L.int(n) for n in expected)
    return f"check({case}, &[{values}], &[{result}])"
