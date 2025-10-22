Variables :
∀i, j ∈ V : xij = 1 si i et j sont dans le meme sous-ensemble, ˆ xij = 0 en cas contraire.
minimizer ∑(i,j)∈E wijxij
t.q. xij + xjp − xip ≤ 1, ∀i, j, p ∈ V (inegalit ´ es triangulaire) ´
xij ∈ {0, 1}.




n = 4

function partitionSommets(n, p)
    model = Model(Cbc.Optimizer)

    # x var bool = 1 si le sommet i appartient à l'ensemble, 0 sinon
    @variable(model, x[1:n, 1:n], Bin)

    # Objectif: minimiser la somme des poids des arêtes
    @objective(model, Min, sum(x[i, j] * p[i, j] for i in 1:n, j in 1:n))

