check(C, X, Y, Expected) ->
    case solution:add(X, Y) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: add(~p, ~p) returned ~p, expected ~p",
                              [C, X, Y, Result, Expected]))})
    end.
