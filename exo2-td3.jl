using JuMP
using Cbc
n = 10
mat = [
 0 1 0 0 1 -1 1 1 -1 -1;
 -1 0 1 1 0 1 1 0 0 1;
 1 -1 0 0 1 1 -1 1 0 -1;
 0 0 1 0 -1 -1 1 -1 -1 -1;
 0 1 1 1 0 -1 1 1 1 1;
 1 -1 -1 1 0 0 1 0 -1 0;
 0 1 -1 0 0 -1 0 -1 1 0;
 -1 1 -1 1 0 0 0 0 -1 1;
 1 0 1 1 0 1 1 -1 0 0;
 -1 0 0 -1 0 0 1 -1 -1 0
 ]

#version 1
Em = [(i,j) for i=1:n, j=1:n if mat[i,j] == -1] # Créer une liste Em contenant les indices (i,j) où mat[i,j] vaut -1
Ep = [(i,j) for i=1:n, j=1:n if mat[i,j] == 1] # Créer une liste Ep contenant les indices (i,j) où mat[i,j] vaut 1
#k=3 # Définir la valeur de k = nombre de groupe sohaité

m = Model(Cbc.Optimizer) # Créer un modèle d'optimisation avec l'optimiseur Cbc
@variable(m, x[1:n, 1:n], Bin) # Déclarer les variables x[i,j] comme des variables binaires

@objective(m, Min, (sum(x[i,j] for (i,j) in Em) + sum(1 - x[i,j] for (i,j) in Ep))/2) # Définir la fonction objectif

#Les contraintes garantissent la cohérence des groupes en assurant que si i et j sont ensemble et j et p sont ensemble, 
#alors i et p doivent aussi être ensemble.
#La symétrie des variables x[i, j] est imposée.
@constraint(m, [i=1:n, j=1:n, p=1:n], x[i,j] + x[j,p] - x[i,p] <= 1) 
@constraint(m, [i=1:n,j=1:n], x[i,j] == x[j,i]) # Ajouter une contrainte de symétrie pour les variables x[i,j]


#y[j] est une variable auxiliaire pour s'assurer que si x[i, j] est 1 pour au moins un i, alors y[j] est 1.

@variable(m, y[1:n], Bin)# Définir les variables auxiliaires y[j] pour les colonnes

# Ajouter la contrainte pour lier y[j] avec x[i, j]
for j in 1:n
    @constraint(m, y[j] >= sum(x[i, j] for i in 1:n) / n) # y[j] doit être 1 si au moins un x[i, j] est 1
    @constraint(m, y[j] <= sum(x[i, j] for i in 1:n)) # y[j] doit être 0 si tous les x[i, j] sont 0
end

#@constraint(m, sum(y[j] for j in 1:n) == k)# Ajouter la contrainte : le nombre de colonnes contenant au moins un 1 est égal à k pour definir k groupe

status= optimize!(m) # Optimiser le modèle
#print(m)
println("Objective value: ", objective_value(m)) # Afficher la valeur de l'objectif
for i in 1:n
    print("group ", i, " : ")
    for j in 1:n
        if value(x[j,i]) > 0.9
            print(j, " ")
        end
    end
    println("")
end
println("")
#println("EM: ", Em) # Afficher la liste Em
#println("EP: ", Ep) # Afficher la liste Ep

#version 2
Em = [(i,j) for i=1:n, j=1:n if mat[i,j] == -1] # Recréer la liste Em
Ep = [(i,j) for i=1:n, j=1:n if mat[i,j] == 1] # Recréer la liste Ep

m2 = Model(Cbc.Optimizer) # Créer un deuxième modèle d'optimisation
@variable(m2, x2[1:n,1:n], Bin) # Déclarer les variables x2[i,j] comme des variables binaires
@variable(m2, z[1:n,1:n], Bin) # Déclarer les variables z[i,j] comme des variables binaires

@objective(m2, Min, (sum(z[i,j] for (i,j) in Em) + sum(1 - z[i,j] for (i,j) in Ep))/2) # Définir la fonction objectif

@constraint(m2, [i=1:n], sum(x2[i, l] for l=1:n) == 1) # Ajouter les contraintes
@constraint(m2, [i=1:n,j=1:n,l=1:n; i!=j], x2[i,l] + x2[j,l]-1 <=z[i,j])
@constraint(m2, [i=1:n,j=1:n,l=1:n; i!=j], (x2[i,l] - x2[j,l])+1 >=z[i,j])

@variable(m2, y[1:n], Bin)# Définir les variables auxiliaires y[j] pour les colonnes

# Ajouter la contrainte pour lier y[j] avec x[i, j]
for j in 1:n
 @constraint(m2, y[j] >= sum(x2[i, j] for i in 1:n) / n) # y[j] doit être 1 si au moins un x[i, j] est 1
 @constraint(m2, y[j] <= sum(x2[i, j] for i in 1:n)) # y[j] doit être 0 si tous les x[i, j] sont 0
end

# Ajouter la contrainte : le nombre de colonnes contenant au moins un 1 est égal à k
@constraint(m2, sum(y[j] for j in 1:n) == k)

set_optimizer_attribute(m2, "seconds", 40) # Définir une limite de temps de 10 secondes pour l'optimiseur
status= optimize!(m2)
#print(m2)
println("Objective value: ", objective_value(m2)) # Afficher la valeur de l'objectif
for i in 1:n
 print("cluster ", i, " : ")
 for j in 1:n
 if value(x2[j,i]) > 0.9
 print(j," ")
 end
 end
 println("")
end
println("")
