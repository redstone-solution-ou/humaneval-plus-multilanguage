check(C, List, Expected) ->
    case solution:next_smallest(List) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: next_smallest(~w) returned ~p, expected ~p",
                [C, List, Result, Expected]))})
    end.
