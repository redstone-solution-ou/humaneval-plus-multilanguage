check(C, String, Expected) ->
    Result = solution:all_prefixes(String),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: all_prefixes(~tp) returned ~tp, expected ~tp",
                [C, String, Result, Expected]))})
    end.
