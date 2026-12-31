def render(case, args, expected) -> str:
    def strings(items):
        array = L.array("const char *", [L.str(s) for s in items])
        return f"{array}, {L.int(len(items))}"

    return f"test_check({case}, {strings(args[0])}, {strings(expected)})"
