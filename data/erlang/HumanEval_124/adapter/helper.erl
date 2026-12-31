check(C, Date, Expected) ->
    case solution:valid_date(Date) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: valid_date(~p) returned ~p, expected ~p",
                [C, Date, Result, Expected]))})
    end.
