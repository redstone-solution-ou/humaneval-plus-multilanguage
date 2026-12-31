check(C, Lst1, Lst2, Expected) ->
    case solution:total_match(Lst1, Lst2) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~tp, expected ~tp", [C, Result, Expected]))})
    end.
