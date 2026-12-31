check(C, N, Expected) ->
    case solution:largest_prime_factor(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: largest_prime_factor(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
