check(C, Grades, Expected) ->
    case solution:numerical_letter_grade(Grades) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p",
                              [C, Actual, Expected]))})
    end.
