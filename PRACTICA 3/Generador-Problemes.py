#!/usr/bin/python3
import random
from faker import Faker
import argparse
import sys

fake = Faker()

def generar_nom_pelicula():
    adjectiu = fake.word()
    substantiu = fake.word()
    return adjectiu.capitalize()+"_"+substantiu.capitalize()



parser = argparse.ArgumentParser()
parser.add_argument("-v", choices=['0', '1', '2', '3', '4','5'], help = "version of the problem")
parser.add_argument("-n", default = 1, help = "number of problem files to be generated, default 1")
parser.add_argument("-dies", default = 5, help = "Numero de dies, default 5")
args = parser.parse_args()

if (not args.v):
    print ("USAGE: python generador.py -v [0..5] (-n number_of_files) (-h help)")
    sys.exit()
v = args.v
n = int(args.n)
ndies = int(args.dies) + 1




for j in range (0,n):
    #   CAPÇALERA
    probl = "(define (problem cinema-problema) (:domain Recomanador) (:objects" +'\n'
    
    #   CREACIÓ DELS OBJECTES
    #DIES
    dies = [f"dia{i}" for i in range(1, ndies)]
    probl += " ".join(dies) + " - dia" + '\n'

    #CONTINGUTS
    n_cont = ndies*5 #sempre creem una mica més de pelicules de les que volem per comprovar el filtratge
    continguts = []

    #Si és la versio 0 només poden haver-hi com a molt 1 preqüela de cada
    if(v == "0"):
        while(n_cont > 0):
            c_pelicula = 1
            nom_cont = generar_nom_pelicula()
            continguts.append( nom_cont + "_" + str(c_pelicula))

            if( random.randint(1,3) == 1):
                continguts.append( nom_cont + "_" + str(c_pelicula+1))
                n_cont-=1

            n_cont-=1
    else:
        while(n_cont > 0):
            c_pelicula = 1
            nom_cont = generar_nom_pelicula()
            continguts.append( nom_cont + "_" + str(c_pelicula))

            if( random.randint(1,3) == 1):
                c_pelicula += 1
                continguts.append( nom_cont + "_" + str(c_pelicula))
                n_cont-=1
                if( random.randint(1,3) == 1):
                    c_pelicula += 1
                    continguts.append( nom_cont + "_" + str(c_pelicula))
                    n_cont-=1 
                    if( random.randint(1,3) == 1):
                        c_pelicula += 1
                        continguts.append( nom_cont + "_" + str(c_pelicula))
                        n_cont-=1 
                        if( random.randint(1,3) == 1):
                            c_pelicula += 1
                            continguts.append( nom_cont + "_" + str(c_pelicula))
                            n_cont-=1 
                            if( random.randint(1,3) == 1):
                                c_pelicula += 1
                                continguts.append( nom_cont + "_" + str(c_pelicula))
                                n_cont-=1 
            n_cont-=1

    probl += " ".join([f"{c}" for c in continguts])
    probl += " - contingut) \n"

    #   INICIALITZACIONS
    probl += "(:init" + '\n'
    
    #Ordenació dels dies
    probl += "\n".join([f"(es-dia-ant {dies[i]} {dies[j]})" for i in range(len(dies)) for j in range(i + 1, len(dies))])  # Cada línia amb els dies consecutius
    probl += "\n"

    if(v >= '2'):
        probl += "\n".join([f"(dia-ant {dies[i]} {dies[i+1]})" for i in range(0, ndies-2)])  # Cada línia amb els dies consecutius
        probl += "\n"

    if v == '3':
        probl += "\n".join([f"(= (num-continguts-dia {dia}) 0)" for dia in dies])
        probl += "\n"

    #Durada dels Dies i dels continguts NOMES AMB V4
    if v == '4':
        probl += "\n".join([f"(= (durada-dia {dia}) 0)" for dia in dies])
        probl += "\n".join([f"(= (duracio-contingut {c}) {random.randint(50,120)})" for c in continguts])
    
    #Predecessors
    for c in continguts:
        if c[-1] != '1':
            probl += "(es-predecessor "+c[:-1]+str(int(c[-1])-1)+" "+c+")\n"

    
    #Paralels només V>=2
    if(v >= '2'):
        paralel = []
        while len(continguts) > 1 and len(paralel) < random.randint(ndies,ndies*3):
            # Tria aleatòriament dues pel·lícules
            p1, p2 = random.sample(continguts, 2)
            # Comprova si són seqüeles o preqüeles
            if p1[:-1] != p2[:-1]:
                if (((p1,p2) not in paralel) and ((p2,p1) not in paralel)): paralel.append((p1, p2))
        probl += "\n".join([f"(es-paralelo {p1} {p2})" for p1, p2 in paralel])

    probl += ") \n"


    #   GOAL
    probl += "(:goal (and \n"
    goals = random.sample(continguts, random.randint(int(ndies/2), ndies))
    probl += "\n".join([f"(vist {goal})" for goal in goals])
    probl += ") \n))"

    f = open('prV' + str(args.v) + '_num' + str(j) + '.pddl', 'w')
    f.write(probl)
    f.close()