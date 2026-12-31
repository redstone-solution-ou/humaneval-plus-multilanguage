check(C, N, Expected) ->
    case solution:fizz_buzz(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: fizz_buzz(~p) returned ~p, expected ~p",
                              [C, N, Result, Expected]))})
    end.
