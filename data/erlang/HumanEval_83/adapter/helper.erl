check(C, N, Expected) ->
    case solution:starts_one_ends(N) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: starts_one_ends(~p) returned ~p, expected ~p",
                [C, N, Actual, Expected]))})
    end.
