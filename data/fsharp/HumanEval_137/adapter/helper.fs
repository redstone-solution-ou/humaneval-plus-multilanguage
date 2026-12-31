let sameResult (result: RealNumber option) (expected: RealNumber option) : bool =
    match result, expected with
    | Some (Float r), Some (Float e) ->
        e.Equals(r) || abs (r - e) <= 1e-06 + 1e-7 * abs e
    | _ -> result = expected

let check (c: int) (a: RealNumber) (b: RealNumber) (expected: RealNumber option) : unit =
    let result = compareOne a b
    if not (sameResult result expected) then
        failwithf "case %d: got %A, expected %A" c result expected
