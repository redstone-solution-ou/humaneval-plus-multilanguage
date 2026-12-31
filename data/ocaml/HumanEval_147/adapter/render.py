def render(case, args, expected):
    return f"check {L.int(case)} {L.int(int(args[0]))} {L.int(int(expected))}"
