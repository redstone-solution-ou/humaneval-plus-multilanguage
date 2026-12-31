let count p l =
  List.fold_left (fun n x -> if p x then n + 1 else n) 0 l

(** In this problem, you will implement a function that takes two lists of
    numbers, and determines whether it is possible to perform an exchange of
    elements between them to make [lst1] a list of only even numbers.

    There is no limit on the number of exchanged elements between [lst1] and
    [lst2]. If it is possible to exchange elements between [lst1] and [lst2]
    to make all the elements of [lst1] even, return ["YES"].
    Otherwise, return ["NO"].

    For example:
    - [exchange [1; 2; 3; 4] [1; 2; 3; 4]] returns ["YES"]
    - [exchange [1; 2; 3; 4] [1; 5; 3; 4]] returns ["NO"]

    It is assumed that the input lists will be non-empty. *)
let exchange (lst1 : int list) (lst2 : int list) : string =
  let odds = count (fun x -> x mod 2 <> 0) lst1 in
  let evens = count (fun x -> x mod 2 = 0) lst2 in
  if evens >= odds then "YES" else "NO"
