check(C, List, Expected) ->
    case solution:largest_smallest_integers(List) of
        Result when Result =:= Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p",
                              [C, Result, Expected]))})
    end.
