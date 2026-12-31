check(C, Lst, Expected) ->
    Result = solution:sum_squares(Lst),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: sum_squares(~w) returned ~p, expected ~p",
                [C, Lst, Result, Expected]))})
    end.
