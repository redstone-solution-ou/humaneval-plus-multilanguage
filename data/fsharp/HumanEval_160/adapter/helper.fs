let check (c: int) (operators: string list) (operands: int64 list) (expected: bigint) : unit =
    let actual: bigint = doAlgebra operators operands
    if actual <> expected then
        failwithf "case %d: got %s, expected %s" c (actual.ToString()) (expected.ToString())
