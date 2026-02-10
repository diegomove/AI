(define (domain Recomanador)
    (:requirements :typing :adl)
    (:types contingut dia - object)

    (:predicates
        (es-predecessor ?c1 - contingut ?c - contingut)
        (asignado-dia ?d - dia ?c - contingut)
        (vist ?c - contingut)
        (es-dia-ant ?d1 - dia ?d2 - dia)
    )

    (:action assignar-contingut
        :parameters (?d - dia ?c - contingut)
        :precondition (and 
            (not (exists (?pred - contingut) (and
                                          (es-predecessor ?pred ?c) 
                                          (not (exists (?d2 - dia) (and 
                                                                  (es-dia-ant ?d2 ?d) 
                                                                  (asignado-dia ?d2 ?pred)))))))
        )
        :effect (and 
            (asignado-dia ?d ?c)
            (vist ?c)
        )
    )
)
