let sameItem (a: 'T) (b: 'T) : bool =
    match box a, box b with
    | (:? float as x), (:? float as y) ->
        x = y || abs (x - y) <= 1e-06 + 1e-7 * abs y
    | _ -> a = b

let check (c: int) (l: 'T list) (expected: 'T list) : unit =
    let result = unique l
    let ok =
        List.length result = List.length expected
        && List.forall2 sameItem result expected
    if not ok then
        failwithf "case %d: got %A, expected %A" c result expected
