check(C, List, Expected) ->
    case solution:sort_array(List) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: sort_array(~w) returned ~w, expected ~w",
                              [C, List, Result, Expected]))})
    end.
