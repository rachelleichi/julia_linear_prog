using JuMP, Cbc

function partition_students(n, E_pos, E_neg)
    model = Model(Cbc.Optimizer)

    # Decision variables
    @variable(model, x[1:n, 1:n], Bin)

    # Symmetry constraints
    for i in 1:n
        for j in i+1:n
            @constraint(model, x[i, j] == x[j, i])
        end
    end

    # x[i, i] should be 0 as no student is grouped with themselves
    for i in 1:n
        @constraint(model, x[i, i] == 0)
    end

    # Objective function
    # Sum of x[i, j] for negative edges and (1 - x[i, j]) for positive edges
    @objective(model, Min, sum(x[i, j] for (i, j) in E_neg) + sum(1 - x[i, j] for (i, j) in E_pos))

    # Optimize the model
    optimize!(model)

    # Get the optimal value
    optimal_value = objective_value(model)
    println("Optimal value: ", optimal_value)

    # Get the decision variable values
    result = value.(x)
    return result
end

# Example input: number of students
n = 4

# Positive and negative edges
E_pos = [(1, 2), (2, 3)]
E_neg = [(1, 3), (3, 4)]

# Run the partitioning function
result = partition_students(n, E_pos, E_neg)
println("Decision variables matrix: ")
println(result)

