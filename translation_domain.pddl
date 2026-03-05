(define (domain exploration_test)
    (:requirements :typing :adl)

    (:types frontier sgobject place - object
            box - sgobject)

    (:predicates
        (at ?p - place)
        (connected ?p1 - place ?p2 - place)
        (obj ?o - sgobject)
        (obj-at ?o - sgobject ?p - place)
        (hand-free)
        (holding ?o - sgobject)
        (visited ?p - place)
    )

    (:rule connect-through-frontier
        :parameters (?p1 - place ?f - frontier ?p2 - place)
        :body (and (connected ?p1 ?f) (connected ?f ?p2))
        :head (connected ?p1 ?p2))

    (:action move
        :parameters (?s - place ?t - place)
        :precondition (and (at ?s) (connected ?s ?t))
        :effect (and (not (at ?s))
                     (at ?t)
                     (visited ?t)
        )
    )

    (:action pick
        :parameters (?o - sgobject ?p - place)
        :precondition (and (at ?p) (obj-at ?o ?p) (hand-free))
        :effect (and (not (obj-at ?o ?p)) (not (hand-free)) (holding ?o)))

    (:action place-obj
        :parameters (?o - sgobject ?p - place)
        :precondition (and (at ?p) (holding ?o))
        :effect (and (obj-at ?o ?p) (hand-free) (not (holding ?o))))

)
