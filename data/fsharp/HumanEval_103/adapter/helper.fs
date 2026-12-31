let check (c: int) (n: int64) (m: int64) (expected: string option) : unit =
    let result = roundedAvg n m
    if result <> expected then
        failwithf "case %d: roundedAvg %d %d returned %A, expected %A" c n m result expected
