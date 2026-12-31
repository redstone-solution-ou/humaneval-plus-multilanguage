check(C, Map, Expected) ->
    case solution:check_dict_case(Map) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: check_dict_case(~tp) returned ~tp, expected ~tp",
                              [C, Map, Result, Expected]))})
    end.
