def render(case, args, expected):
    def items(values):
        return "std::vector<std::any>{" + ", ".join(wrap(v) for v in values) + "}"

    def wrap(v):
        if v is None:
            return "std::any{}"
        if isinstance(v, bool):
            return "std::any(" + L.bool(v) + ")"
        if isinstance(v, int):
            return "std::any(std::int64_t(" + L.int(v) + "))"
        if isinstance(v, float):
            return "std::any(" + L.double(v) + ")"
        if isinstance(v, str):
            return "std::any(" + L.str(v) + ")"
        if isinstance(v, (list, tuple)):
            return "std::any(" + items(v) + ")"
        if isinstance(v, dict):
            if all(isinstance(k, str) for k in v):
                pairs = ", ".join(
                    "std::pair<const std::string, std::any>(" + L.str(k) + ", " + wrap(x) + ")"
                    for k, x in v.items()
                )
                return "std::any(std::map<std::string, std::any>{" + pairs + "})"
            pairs = ", ".join(
                "std::pair<std::any, std::any>(" + wrap(k) + ", " + wrap(x) + ")"
                for k, x in v.items()
            )
            return "std::any(std::vector<std::pair<std::any, std::any>>{" + pairs + "})"
        raise TypeError("unsupported value: " + repr(v))

    want = "std::vector<std::int64_t>{" + ", ".join(L.int(v) for v in expected) + "}"
    return "test_check(" + str(case) + ", " + items(args[0]) + ", " + want + ")"
