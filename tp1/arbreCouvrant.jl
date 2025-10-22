using JuMP, Cbc

# Example adjacency matrix with weights
p = [
    0 1 2 3;
    1 0 4 5;
    2 4 0 6;
    3 5 6 0
]

n = 4

function arbreCouvrant(n, p)
    model = Model(Cbc.Optimizer)

    # Variable x[i, j] = 1 if edge (i, j) is in the spanning tree, 0 otherwise
    @variable(model, x[1:n, 1:n], Bin)

    # Objective: minimize the sum of the weights of the edges in the spanning tree
    @objective(model, Min, sum(p[i, j] * x[i, j] for i in 1:n, j in 1:n))

    # Each node must be connected to exactly one other node (degree constraints)
    for i in 1:n
        @constraint(model, sum(x[i, j] for j in 1:n if i != j) == 1)
    end

    # Ensure the solution is a spanning tree (no cycles)
    # Using a helper variable to track connected components
    @variable(model, y[1:n], Bin)
    
    for i in 2:n
        for j in 1:i-1
            @constraint(model, x[i, j] + x[j, i] <= y[i] + y[j])
        end
    end
    
    return model
end

result = arbreCouvrant(n, p)
optimize!(result)

println("La solution est ", objective_value(result))

