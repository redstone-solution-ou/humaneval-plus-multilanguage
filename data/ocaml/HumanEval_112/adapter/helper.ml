let check c s chars (expected : string * bool) =
  let result = reverse_delete s chars in
  if result <> expected then begin
    let (rs, rb) = result and (es, eb) = expected in
    Printf.eprintf "case %d: got (%S, %b), expected (%S, %b)\n" c rs rb es eb;
    exit 1
  end
