check(C, X, N, Expected) ->
    case solution:is_simple_power(X, N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_simple_power(~p, ~p) returned ~p, expected ~p",
                [C, X, N, Result, Expected]))})
    end.
