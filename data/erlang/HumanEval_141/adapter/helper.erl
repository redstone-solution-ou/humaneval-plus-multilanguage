check(C, FileName, Expected) ->
    case solution:file_name_check(FileName) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: file_name_check(~tp) returned ~tp, expected ~tp",
                [C, FileName, Actual, Expected]))})
    end.
