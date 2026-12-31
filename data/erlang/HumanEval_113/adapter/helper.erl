check(C, Lst, Expected) ->
    case solution:odd_count(Lst) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp", [C, Result, Expected]))})
    end.
