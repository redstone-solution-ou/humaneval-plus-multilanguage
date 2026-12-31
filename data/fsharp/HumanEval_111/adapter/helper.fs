let check (c: int) (test: string) (expected: (string * int64) list) : unit =
    let result = histogram test
    let expectedMap = Map.ofList expected

    if result <> expectedMap then
        failwithf "case %d: got %A, expected %A" c (Map.toList result) (Map.toList expectedMap)
