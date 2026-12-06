; DISABLE-TESTER: dump
; REQUIRES: unrestricted-mode
; COMMAND-LINE: --produce-interpolants
; SCRUBBER: grep -o "does not derive any finite term (the grammar is not well-founded)"
; EXPECT: does not derive any finite term (the grammar is not well-founded)
; EXIT: 1
; N derives no term, so neither does Start.
(set-logic LIA)
(declare-fun x () Int)
(assert (> x 0))
(get-interpolant I (> x (- 1))
  ((Start Bool) (N Int)) (
    (Start Bool ((> x N)))
    (N Int ((+ N 1)))))
