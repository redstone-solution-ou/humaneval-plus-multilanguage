check(C, N, Expected) ->
    case solution:digits(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: digits(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
