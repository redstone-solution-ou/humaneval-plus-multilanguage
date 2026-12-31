check(C, Numbers, Expected) ->
    Result = solution:sort_numbers(Numbers),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: sort_numbers(~p) returned ~p, expected ~p",
                              [C, Numbers, Result, Expected]))})
    end.
