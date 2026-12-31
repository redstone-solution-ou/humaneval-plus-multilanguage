check(C, X, N, Expected) ->
    case solution:simplify(X, N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: simplify(~p, ~p) returned ~p, expected ~p",
                [C, X, N, Result, Expected]))})
    end.
