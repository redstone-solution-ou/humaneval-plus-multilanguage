check(C, N, Expected) ->
    case solution:is_prime(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_prime(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
