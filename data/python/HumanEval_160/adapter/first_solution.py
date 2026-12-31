def do_algebra(operator, operand):
    """
    Given two lists operator, and operand. The first list has basic algebra operations, and 
    the second list is a list of integers. Use the two given lists to build the algebric 
    expression and return the evaluation of this expression.

    The basic algebra operations:
    Addition ( + ) 
    Subtraction ( - ) 
    Multiplication ( * ) 
    Floor division ( // ) 
    Exponentiation ( ** ) 

    Example:
    operator['+', '*', '-']
    array = [2, 3, 4, 5]
    result = 2 + 3 * 4 - 5
    => result = 9

    Note:
        The length of operator list is equal to the length of operand list minus one.
        Operand is a list of of non-negative integers.
        Operator list has at least one operator, and operand list has at least two operands.

    """
    allowed = {'+', '-', '*', '//', '**'}
    if len(operator) != len(operand) - 1:
        raise ValueError("operator must have exactly one fewer element than operand")

    parts = [str(int(operand[0]))]
    for op, value in zip(operator, operand[1:]):
        if op not in allowed:
            raise ValueError("unsupported operator: {!r}".format(op))
        parts.append(op)
        parts.append(str(int(value)))

    # Safe to evaluate: only integers and whitelisted operators are present.
    return eval(' '.join(parts))
