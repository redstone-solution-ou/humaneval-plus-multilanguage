check(C, S0, S1, Expected) ->
    case solution:same_chars(S0, S1) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: same_chars(~tp, ~tp) returned ~tp, expected ~tp",
                [C, S0, S1, Result, Expected]))})
    end.
