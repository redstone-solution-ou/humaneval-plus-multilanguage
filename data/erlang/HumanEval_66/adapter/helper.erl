check(C, S, Expected) ->
    case solution:digit_sum(S) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: digit_sum(~tp) returned ~tp, expected ~tp",
                [C, S, Result, Expected]))})
    end.
