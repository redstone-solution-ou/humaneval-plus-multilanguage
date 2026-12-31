check(C, N, Expected) ->
    case solution:get_odd_collatz(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: get_odd_collatz(~w) returned ~w, expected ~w",
                              [C, N, Result, Expected]))})
    end.
