check(C, A, B, Expected) ->
    case solution:string_xor(A, B) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: string_xor(~tp, ~tp) returned ~tp, expected ~tp",
                [C, A, B, Result, Expected]))})
    end.
