check(C, String, Substring, Expected) ->
    Result = solution:how_many_times(String, Substring),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: how_many_times(~tp, ~tp) returned ~tp, expected ~tp",
                [C, String, Substring, Result, Expected]))})
    end.
