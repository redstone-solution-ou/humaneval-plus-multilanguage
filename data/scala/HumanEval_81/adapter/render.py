def render(case, args, expected):
    grades = "List(" + ", ".join(L.double(x) for x in args[0]) + ")"
    result = "List(" + ", ".join(L.str(x) for x in expected) + ")"
    return "check(" + str(case) + ", " + grades + ", " + result + ")"
