check(C, N, Expected) ->
    case solution:special_factorial(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: special_factorial(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
