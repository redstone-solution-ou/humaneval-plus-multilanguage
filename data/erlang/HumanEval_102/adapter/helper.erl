check(C, X, Y, Expected) ->
    case solution:choose_num(X, Y) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: choose_num(~p, ~p) returned ~p, expected ~p",
                              [C, X, Y, Result, Expected]))})
    end.
