# Fonction pour trouver la ville la plus proche qui n'a pas encore été visitée
function plus_proche_voisin(depart, non_visites, d)
    min_distance = Inf
    ville_proche = -1
    for ville in non_visites
        if d[depart, ville] < min_distance
            min_distance = d[depart, ville]
            ville_proche = ville
        end
    end
    return ville_proche
end

# Fonction pour résoudre le problème du voyageur de commerce avec l'heuristique du plus proche voisin
function heuristique_plus_proche_voisin(n, d)
    solution = [1] # Commencer à la première ville
    depart = 1
    non_visites = setdiff(1:n, solution) # Villes non encore visitées
    
    for i in 1:(n-1)
        next_ville = plus_proche_voisin(depart, non_visites, d)
        push!(solution, next_ville)
        depart = next_ville
        non_visites = setdiff(non_visites, [next_ville])
    end
    
    return solution
end

# Exemple d'utilisation
n = 4
d = [0 24 31 19; 24 0 30 15; 31 30 0 25; 19 15 25 0]

# Obtenir la solution
solution = heuristique_plus_proche_voisin(n, d)

# Afficher la solution
println("La solution de l'heuristique du plus proche voisin est : ", solution)

