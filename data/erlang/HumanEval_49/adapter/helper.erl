check(C, N, P, Expected) ->
    case solution:modp(N, P) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: modp(~p, ~p) returned ~p, expected ~p",
                [C, N, P, Result, Expected]))})
    end.
