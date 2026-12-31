check(C, Numbers, Expected) ->
    Result = solution:find_closest_elements(Numbers),
    case same_pair(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~p, expected ~p", [C, Result, Expected]))})
    end.

same_pair({A, B}, {ExpectedA, ExpectedB}) ->
    close(A, ExpectedA) andalso close(B, ExpectedB);
same_pair(_, _) ->
    false.

close(Result, Expected) when is_number(Result) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
close(_, _) ->
    false.
