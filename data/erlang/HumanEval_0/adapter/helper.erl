check(C, Numbers, Threshold, Expected) ->
    Result = solution:has_close_elements(Numbers, Threshold),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: has_close_elements(~p, ~p) returned ~p, expected ~p",
                [C, Numbers, Threshold, Result, Expected]))})
    end.
