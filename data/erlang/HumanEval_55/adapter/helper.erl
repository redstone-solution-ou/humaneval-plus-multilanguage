check(C, N, Expected) ->
    case solution:fib(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: fib(~p) returned ~p, expected ~p",
                              [C, N, Result, Expected]))})
    end.
