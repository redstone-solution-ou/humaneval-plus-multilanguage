(** [will_it_fly q w] is [true] if the object [q] will fly, and [false]
    otherwise.

    The object [q] will fly if it is balanced (it is a palindromic list) and
    the sum of its elements is less than or equal to the maximum possible
    weight [w].

    Examples:
    - [will_it_fly [1; 2] 5 = false]:
      1+2 is less than the maximum possible weight, but it is unbalanced.
    - [will_it_fly [3; 2; 3] 1 = false]:
      it is balanced, but 3+2+3 is more than the maximum possible weight.
    - [will_it_fly [3; 2; 3] 9 = true]:
      3+2+3 is less than the maximum possible weight, and it is balanced.
    - [will_it_fly [3] 5 = true]:
      3 is less than the maximum possible weight, and it is balanced. *)
let will_it_fly (q : int list) (w : int) : bool =
  List.fold_left ( + ) 0 q <= w && List.equal Int.equal q (List.rev q)
