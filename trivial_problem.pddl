(define (problem exploration_test_instance)
  (:domain exploration_test)

  (:objects p1 p2 p3 )

  (:init
      (place p1)
      (place p2)
      (place p3)

      ;; Robot start location
      (at p1)

      (connected p1 p2)
      (connected p2 p1)
      (connected p2 p3)
      (connected p3 p2)

  )

  (:goal (and (visited p3) (visited p2)))
)
