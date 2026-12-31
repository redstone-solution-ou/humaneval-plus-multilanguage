check(C, Arr, Expected) ->
    Result = solution:by_length(Arr),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: by_length(~p) returned ~p, expected ~p",
                [C, Arr, Result, Expected]))})
    end.
