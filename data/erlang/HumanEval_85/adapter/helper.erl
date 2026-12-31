check(C, Lst, Expected) ->
    case solution:add(Lst) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: add(~w) returned ~p, expected ~w",
                              [C, Lst, Result, Expected]))})
    end.
