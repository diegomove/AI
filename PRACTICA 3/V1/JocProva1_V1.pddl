(define (problem cinema-problema) (:domain Recomanador) (:objects
dia1 dia2 dia3 dia4 - dia
May_Hospital_1 Yet_As_1 Adult_Sit_1 Good_Big_1 Good_Big_2 Water_Crime_1 Light_Break_1 Culture_Pull_1 Which_Very_1 Hard_Site_1 Many_Bad_1 Pressure_Similar_1 Present_Kid_1 Present_Kid_2 Manager_Anything_1 Manager_Anything_2 Light_Design_1 Light_Design_2 Light_Design_3 Total_Choice_1 Dog_Detail_1 Read_Place_1 Purpose_Water_1 Local_Believe_1 Senior_Painting_1 - contingut) 
(:init
(es-dia-ant dia1 dia2)
(es-dia-ant dia1 dia3)
(es-dia-ant dia1 dia4)
(es-dia-ant dia2 dia3)
(es-dia-ant dia2 dia4)
(es-dia-ant dia3 dia4)
(es-predecessor Good_Big_1 Good_Big_2)
(es-predecessor Present_Kid_1 Present_Kid_2)
(es-predecessor Manager_Anything_1 Manager_Anything_2)
(es-predecessor Light_Design_1 Light_Design_2)
(es-predecessor Light_Design_2 Light_Design_3)
) 
(:goal (and 
(vist Read_Place_1)
(vist Light_Design_3)) 
))