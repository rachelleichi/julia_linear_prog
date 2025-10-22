import Pkg; 

Pkg.add("Cbc")
function modele_affectation(n, p)
    # Création du modèle
    model = Model(CPLEX.Optimizer)

    # Déclaration des variables de décision
    @variable(model, x[1:n, 1:n], Bin)

    # Fonction objectif : maximiser la productivité totale
    @objective(model, Max, sum(p[i, j] * x[i, j] for i in 1:n, j in 1:n))

    # Contraintes : chaque personne est affectée à exactement une tâche
    for i in 1:n
        @constraint(model, sum(x[i, j] for j in 1:n) == 1)
    end

    # Contraintes : chaque tâche est effectuée par exactement une personne
    for j in 1:n
        @constraint(model, sum(x[i, j] for i in 1:n) == 1)
    end

    return model
end

# Données d'exemple
n = 5
p = [13 24 31 19 40 29;
     18 25 30 15 43 22;
     20 20 27 25 34 33;
     23 26 28 18 37 30;
     28 33 34 17 38 20;
     19 36 25 27 45 24]

# Résolution du modèle
model = modele_affectation(n, p)
optimize!(model)

# Affichage des résultats
println("Productivité totale maximale : ", objective_value(model))
println("Affectation optimale :")
for i in 1:n
    for j in 1:n
        if value(model[:x][i, j]) > 0.5
            println("Personne ", i, " affectée à la tâche ", j, " avec une productivité de ", p[i, j])
        end
    end
end

