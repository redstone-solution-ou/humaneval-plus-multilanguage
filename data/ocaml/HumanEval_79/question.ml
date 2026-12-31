(** [decimal_to_binary decimal] converts the non-negative integer [decimal] to
    binary format. The result is a string in which each character represents a
    binary digit, either ['0'] or ['1'].

    An extra couple of characters ["db"] is added at the beginning and at the
    end of the string. The extra characters are there to help with the format.

    Examples:
    - [decimal_to_binary 15 = "db1111db"]
    - [decimal_to_binary 32 = "db100000db"] *)
let decimal_to_binary (decimal : int) : string =
  failwith "not implemented"
