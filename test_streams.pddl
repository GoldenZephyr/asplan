(:stream frontier-generates-place
  :inputs (?f - frontier)
  :domain ()
  :outputs (?p - place)
  :certified (and (connected ?f ?p)))

(:stream unobserved-place-generates-food
  :inputs (?p - place)
  :domain (not (visited ?p))
  :outputs (?c - food)
  :certified (obj-at ?c ?p))

(:derived frontier-connects-places
    :inputs (?p1 - place ?f - frontier ?p2 - place)
    :domain (and (connected ?p1 ?f) (connected ?f ?p2))
    :certified (connected ?p1 ?p2))
