check(C, List, Expected) ->
    Result = solution:strange_sort_list(List),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: strange_sort_list(~w) returned ~w, expected ~w",
                              [C, List, Result, Expected]))})
    end.
