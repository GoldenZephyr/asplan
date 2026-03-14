(define (domain exploration_test)
    (:requirements :typing :adl)

    (:types sgobject location - object
            place frontier - location
            food box - sgobject)

    (:predicates
        (at ?p - place)
        (connected ?p1 - location ?p2 - location)
        (obj ?o - sgobject)
        (obj-at ?o - sgobject ?p - place)
        (hand-free)
        (holding ?o - sgobject)
        (visited ?p - place)
    )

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
