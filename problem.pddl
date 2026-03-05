(define (problem exploration_test_instance)
  (:domain exploration_test)

  (:objects
    p1 p2 p3 p4 p5 p6 - place
    ; p1 p2 p3 - place
    box1 - box)

  (:init

      ;; Robot start location
      (at p1)
      (visited p1)

      ;; Object start location (furthest cell)
      (obj-at box1 p2)
      ; (obj-at box2 p3)

      ;; Hand initially free
      (hand-free)

      ;; 2x3 Grid Connectivity
      ;; Layout:
      ;; p1 p2 p3
      ;; p4 p5 p6

      ;; Horizontal connections (top row)
      (connected p1 p2)
      (connected p2 p1)
      (connected p2 p3)
      (connected p3 p2)

      ;; Horizontal connections (bottom row)
      (connected p4 p5)
      (connected p5 p4)
      (connected p5 p6)
      (connected p6 p5)

      ;; Vertical connections
      (connected p1 p4)
      (connected p4 p1)

      (connected p2 p5)
      (connected p5 p2)

      (connected p3 p6)
      (connected p6 p3)
  )

  ; (:goal
  ;     (and
  ;         (obj-at box1 p1)
  ;     )
  ; )

  ; (:goal (and (visited p1) (visited p2)))
  ; (:goal (forall (?p - place) (visited ?p)))
  ; (:goal (forall (?x - box) (holding ?x)))
  (:goal (exists (?x - box) (holding ?x)))

)
