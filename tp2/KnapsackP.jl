using JuMP, Cbc

function knapsack_plne(val, wt, D)
    n = length(val)
    model = Model(Cbc.Optimizer)
    #set optimizer attribute(model,"seconds",300)

    # Variables binaires indiquant si l'objet est sélectionné ou non
    @variable(model, x[1:n], Bin)

    # Objectif: maximiser la valeur totale des objets sélectionnés
    @objective(model, Max, sum(val[i] * x[i] for i in 1:n))

    # Contrainte: la somme des poids des objets sélectionnés ne doit pas dépasser la capacité du sac
    @constraint(model, sum(wt[i] * x[i] for i in 1:n) <= D)

    # Résoudre le modèle
    optimize!(model)

    # Récupérer les valeurs des variables optimales
    selected_items = value.(x)

    # Récupérer la valeur optimale totale
    optimal_value = objective_value(model)

    println("Objets sélectionnés: ", selected_items)
    println("Valeur totale: ", optimal_value)
end

val = [92,57,49, 68,60,43,67,84,87,72]
wt = [23,31, 29, 44, 53,38,63,85,89,82] 
D = 165

knapsack_plne(val, wt, D)

