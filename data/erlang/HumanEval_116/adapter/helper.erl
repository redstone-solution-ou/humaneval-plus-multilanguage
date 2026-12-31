check(C, Arr, Expected) ->
    Result = solution:sort_array(Arr),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: sort_array(~w) returned ~w, expected ~w",
                              [C, Arr, Result, Expected]))})
    end.
