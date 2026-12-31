check(C, Words, Expected) ->
    Result = solution:sorted_list_sum(Words),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~tp, expected ~tp",
                              [C, Result, Expected]))})
    end.
