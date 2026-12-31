check(C, S, N, Expected) ->
    case solution:fruit_distribution(S, N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: fruit_distribution(~p, ~p) returned ~p, expected ~p",
                [C, S, N, Result, Expected]))})
    end.
