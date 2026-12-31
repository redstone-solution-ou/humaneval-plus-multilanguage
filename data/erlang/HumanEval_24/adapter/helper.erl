check(C, N, Expected) ->
    case solution:largest_divisor(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: largest_divisor(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
