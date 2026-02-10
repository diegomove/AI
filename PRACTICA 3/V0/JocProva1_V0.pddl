(define (problem cinema-problema) (:domain Recomanador) (:objects
dia1 dia2 dia3 dia4 - dia
Both_Movement_1 Range_Site_1 Radio_Door_1 Once_Every_1 Early_Establish_1 Office_Reality_1 Office_Reality_2 Tax_Total_1 Could_Green_1 Could_Green_2 Physical_Situation_1 Physical_Situation_2 Certain_Seven_1 Series_Defense_1 Area_Day_1 Cut_Well_1 Where_Candidate_1 Important_Meet_1 Important_Meet_2 Art_School_1 Cause_Study_1 Trade_Build_1 Trade_Build_2 Local_Clear_1 Local_Clear_2 - contingut) 
(:init
(es-dia-ant dia1 dia2)
(es-dia-ant dia1 dia3)
(es-dia-ant dia1 dia4)
(es-dia-ant dia2 dia3)
(es-dia-ant dia2 dia4)
(es-dia-ant dia3 dia4)
(es-predecessor Office_Reality_1 Office_Reality_2)
(es-predecessor Could_Green_1 Could_Green_2)
(es-predecessor Physical_Situation_1 Physical_Situation_2)
(es-predecessor Important_Meet_1 Important_Meet_2)
(es-predecessor Trade_Build_1 Trade_Build_2)
(es-predecessor Local_Clear_1 Local_Clear_2)
) 
(:goal (and 
(vist Office_Reality_2)
(vist Once_Every_1)) 
))