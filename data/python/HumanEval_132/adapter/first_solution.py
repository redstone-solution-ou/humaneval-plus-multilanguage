def is_nested(string):
    '''
    Create a function that takes a string as input which contains only square brackets.
    The function should return True if and only if there is a valid subsequence of brackets 
    where at least one bracket in the subsequence is nested.

    is_nested('[[]]') ➞ True
    is_nested('[]]]]]]][[[[[]') ➞ False
    is_nested('[][]') ➞ False
    is_nested('[]') ➞ False
    is_nested('[[][]]') ➞ True
    is_nested('[[]][[') ➞ True
    '''
    # A nested valid subsequence exists iff '[[]]' is a subsequence of string.
    target = '[[]]'
    matched = 0
    for char in string:
        if char == target[matched]:
            matched += 1
            if matched == len(target):
                return True
    return False
