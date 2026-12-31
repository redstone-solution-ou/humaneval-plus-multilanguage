let check c (numbers : int list) (expected : int * int) =
  let result = sum_product numbers in
  if result <> expected then begin
    let (rs, rp) = result in
    let (es, ep) = expected in
    Printf.eprintf "case %d: got (%d, %d), expected (%d, %d)\n" c rs rp es ep;
    exit 1
  end
