# Function to find the nearest neighbor
function plus_proche_voisin(ville, V, d)
    min_distance = Inf
    ville_proche = -1

    for v in V
        if d[ville, v] < min_distance
            min_distance = d[ville, v]
            ville_proche = v
        end
    end
    return ville_proche
end

# Function to determine the best insertion
function meilleure_insertion(W, V, d)
    best_increase = Inf
    best_ville = -1
    best_position = -1

    for z in V
        for i in 1:length(W)-1
            v = W[i]
            w = W[i+1]
            increase = d[v, z] + d[z, w] - d[v, w]
            if increase < best_increase
                best_increase = increase
                best_ville = z
                best_position = i
            end
        end
        # Consider insertion at the beginning and end of the path
        v = W[end]
        w = W[1]
        increase = d[v, z] + d[z, w] - d[v, w]
        if increase < best_increase
            best_increase = increase
            best_ville = z
            best_position = length(W)
        end
    end

    return best_ville, best_position
end

# Function to solve the Traveling Salesman Problem with the Best Insertion heuristic
function heuristique_meilleure_insertion(n, d)
    V = collect(1:n)  # Set of cities to visit
    W = [1]  # Start with the first city
    deleteat!(V, 1)  # Remove the initial city from V

    # Find and insert the nearest neighbor to the first city
    v = plus_proche_voisin(W[1], V, d)
    push!(W, v)
    deleteat!(V, findfirst(x -> x == v, V))

    while !isempty(V)
        z, position = meilleure_insertion(W, V, d)
        insert!(W, position + 1, z)
        deleteat!(V, findfirst(x -> x == z, V))  # Remove the inserted city z from V
    end

    return W
end

# Example usage
n = 4
d = [0 24 31 19; 24 0 30 15; 31 30 0 25; 19 15 25 0]

# Get the solution
solution = heuristique_meilleure_insertion(n, d)

# Display the solution
println("The solution of the Best Insertion heuristic is: ", solution)

