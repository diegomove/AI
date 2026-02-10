(define (domain Recomanador)
    (:requirements :adl :typing :fluents)
    (:types contingut dia - object)

    (:predicates
        (es-predecessor ?c1 - contingut ?c - contingut)
        (es-paralelo ?c1 - contingut ?c2 - contingut)
        (asignado-dia ?d - dia ?c - contingut)
        (ja-assignat ?c)
        (vist ?c - contingut)
        (es-dia-ant ?d1 - dia ?d2 - dia)
        (dia-ant ?d1 - dia ?d2 - dia)
    )

    (:functions
        (num-continguts-dia ?d - dia)
    )

    (:action assignar-contingut
        :parameters (?d - dia ?c - contingut)
        :precondition (and 
            (< (num-continguts-dia ?d) 3)
            (forall (?pred - contingut) (or 
                                          (not (es-predecessor ?pred ?c)) 
                                          (exists (?d2 - dia) (and 
                                                                  (es-dia-ant ?d2 ?d) 
                                                                  (asignado-dia ?d2 ?pred)))))
            (forall (?par - contingut) (or 
                                          (not (or (es-paralelo ?par ?c) (es-paralelo ?c ?par))) 
                                          (not (exists (?d2 - dia) (and 
                                                                    (asignado-dia ?d2 ?par) (and
                                                                                             (not (= ?d2 ?d)) 
                                                                                             (not (or (dia-ant ?d2 ?d) (dia-ant ?d ?d2))))))))) 
        )
        :effect (and 
            (asignado-dia ?d ?c)
            (ja-assignat ?c)
            (increase (num-continguts-dia ?d) 1)
            (when (forall (?par2 - contingut) (or 
                                                (not (or (es-paralelo ?par2 ?c) (es-paralelo ?c ?par2))) 
                                                (and 
                                                    (or (es-paralelo ?par2 ?c) (es-paralelo ?c ?par2)) 
                                                    (ja-assignat ?par2)))) 
                                                (vist ?c))
        )
    )
)