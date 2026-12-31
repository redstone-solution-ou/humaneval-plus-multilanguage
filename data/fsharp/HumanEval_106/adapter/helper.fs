let check (c: int) (n: int64) (expected: bigint list) : unit =
    let result = f n
    if result <> expected then
        let show (items: bigint list) =
            items |> List.map string |> String.concat "; " |> sprintf "[%s]"
        failwithf "case %d: f %d returned %s, expected %s" c n (show result) (show expected)
