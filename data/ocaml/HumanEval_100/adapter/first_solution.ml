(** Given a positive integer [n], make a pile of [n] levels of stones.

    The first level has [n] stones. The number of stones in the next level is:
    - the next odd number if [n] is odd;
    - the next even number if [n] is even.

    Return the number of stones in each level as a list, where the element at
    index [i] is the number of stones in level [i + 1].

    Examples:
    {[
      make_a_pile 3 = [3; 5; 7]
    ]} *)
let make_a_pile (n : int) : int list =
  List.init n (fun i -> n + (2 * i))
