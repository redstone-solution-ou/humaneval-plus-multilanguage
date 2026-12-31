def render(case, args, expected):
    def strings(items):
        if not items:
            return "new List<string>()"
        return "new List<string> { " + ", ".join(L.str(s) for s in items) + " }"

    lst1, lst2 = args
    return f"Check({case}, {strings(lst1)}, {strings(lst2)}, {strings(expected)})"
