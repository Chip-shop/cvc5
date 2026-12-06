; DISABLE-TESTER: dump
; REQUIRES: unrestricted-mode
; COMMAND-LINE: --produce-abducts
; SCRUBBER: grep -o "Cannot enumerate values of non-well-founded datatype"
; EXPECT: Cannot enumerate values of non-well-founded datatype
; EXIT: 1
; N derives no term, so neither does Start. This used to recurse without bound
; while enumerating the values of the grammar's datatype.
(set-logic ALL)
(declare-fun x () Int)
(get-abduct A (> x 0)
  ((Start Bool) (N Int)) (
    (Start Bool ((> x N)))
    (N Int ((+ N 1)))))
