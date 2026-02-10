(define (problem cinema-problema) (:domain Recomanador) (:objects
dia1 dia2 - dia
Civil_Long_1 Civil_Long_2 Feel_Mouth_1 Next_Recognize_1 Next_Recognize_2 Pattern_Government_1 Pattern_Government_2 Shake_Teach_1 Family_Someone_1 Family_Someone_2 - contingut) 
(:init
(es-dia-ant dia1 dia2)

(es-predecessor Civil_Long_1 Civil_Long_2)
(es-predecessor Next_Recognize_1 Next_Recognize_2)
(es-predecessor Pattern_Government_1 Pattern_Government_2)
(es-predecessor Family_Someone_1 Family_Someone_2)
) 
(:goal (and 
(vist Pattern_Government_2)
(vist Family_Someone_1)
(vist Civil_Long_2)
(vist Family_Someone_2)
(vist Next_Recognize_2)
(vist Feel_Mouth_1))
))