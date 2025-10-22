function knapsack(n, w, val, wt)
    # Initialize the matrix
    mat = zeros(Int, n + 1, w + 1)
    
    # Fill in the base cases
    for r in 1:w + 1
        mat[1, r] = 0
    end
    for c in 1:n + 1
        mat[c, 1] = 0
    end
    
    # Main logic
    for item in 1:n
        for capacity in 1:w
            maxValWithoutCurr = mat[item, capacity]
            maxValWithCurr = 0
            weightOfCurr = wt[item]
            if capacity >= weightOfCurr
                maxValWithCurr = val[item]
                remainingCapacity = capacity - weightOfCurr
                if remainingCapacity > 0  # Ensure remaining capacity is within bounds
                    maxValWithCurr += mat[item, remainingCapacity]
                end
            end
            mat[item + 1, capacity + 1] = max(maxValWithoutCurr, maxValWithCurr)
        end
    end
    
    return mat
end

n = 10
val = [92,57,49, 68,60,43,67,84,87,72]
wt = [23,31, 29, 44, 53,38,63,85,89,82] 
D = 165

result = knapsack(n, D, val, wt)
println("Valeur maximale obtenue : ", result[n + 1, D + 1])
println("Tableau des valeurs : ")
println(result)

