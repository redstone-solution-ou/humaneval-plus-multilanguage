check(C, S, Expected) ->
    case solution:is_happy(S) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_happy(~tp) returned ~tp, expected ~tp",
                [C, S, Result, Expected]))})
    end.
