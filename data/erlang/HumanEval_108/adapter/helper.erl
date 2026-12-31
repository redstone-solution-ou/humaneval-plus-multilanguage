check(C, Arr, Expected) ->
    Result = solution:count_nums(Arr),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: count_nums returned ~p, expected ~p",
                [C, Result, Expected]))})
    end.
