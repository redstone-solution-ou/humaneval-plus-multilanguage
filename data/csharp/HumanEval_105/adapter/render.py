def render(case, args, expected) -> str:
    def array(type_name, items):
        if not items:
            return "new " + type_name + "[] { }"
        return "new " + type_name + "[] { " + ", ".join(items) + " }"

    arr = array("long", [L.long(x) for x in args[0]])
    exp = array("string", [L.str(s) for s in expected])
    return f"Check({case}, {arr}, {exp})"
