check(C, A, B, Expected) ->
    case solution:greatest_common_divisor(A, B) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: greatest_common_divisor(~p, ~p) returned ~p, expected ~p",
                [C, A, B, Result, Expected]))})
    end.
