(define (domain Recomanador)
    (:requirements :typing :adl :fluents)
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
        (durada-dia ?d - dia)
        (duracio-contingut ?c - contingut)
    )

    (:action assignar-contingut
        :parameters (?d - dia ?c - contingut)
        :precondition (and 
            (<= (+ (durada-dia ?d) (duracio-contingut ?c)) 200)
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
            (increase (durada-dia ?d) (duracio-contingut ?c))
            (asignado-dia ?d ?c)
            (ja-assignat ?c)
            (when (forall (?par2 - contingut) (or 
                                                (not (or (es-paralelo ?par2 ?c) (es-paralelo ?c ?par2))) 
                                                (and 
                                                    (or (es-paralelo ?par2 ?c) (es-paralelo ?c ?par2)) 
                                                    (ja-assignat ?par2)))) 
                                                (vist ?c))
        )
    )
)
