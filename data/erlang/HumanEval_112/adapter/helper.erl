check(C, S, Chars, Expected) ->
    case solution:reverse_delete(S, Chars) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: reverse_delete(~tp, ~tp) returned ~tp, expected ~tp",
                [C, S, Chars, Result, Expected]))})
    end.
