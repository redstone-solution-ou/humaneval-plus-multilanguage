def render(case, args, expected):
    arr, k = args
    arr_text = L.list([L.int(x) for x in arr])
    expected_text = L.list([L.int(x) for x in expected])
    return f"check {L.int(case)} {arr_text} {L.int(k)} {expected_text}"
