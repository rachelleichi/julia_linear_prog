using JuMP, Cbc

# Matrice de voisinage
p = [
    1 1 1 1;
    1 1 1 1;
    1 1 1 1;
    1 1 1 1
]

n = 4

function ensembleLibre(n, p)
    model = Model(Cbc.Optimizer)

    # x var bool = 1 si le sommet i appartient à l'ensemble, 0 sinon
    @variable(model, x[1:n], Bin)

    # Objectif: maximiser le nombre d'ensembles de sommets non voisins
    @objective(model, Max, sum(x[i] for i in 1:n))

    # Contraintes: pour chaque paire de sommets voisins, au plus un sommet peut appartenir à l'ensemble
    for i in 1:n
        for j in i+1:n
            if p[i, j] == 1
                @constraint(model, x[i] + x[j] <= 1)
            end
        end
    end

    return model
end

result = ensembleLibre(n, p)
optimize!(result)

println("La solution est ", objective_value(result))

