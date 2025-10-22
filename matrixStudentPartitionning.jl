# students partitionning 

M=[0  1 -1
  1  0  1
 -1 1  0]
 
 
 
 using JuMP, Cbc
 
 function partition_students(n,M)
     model = Model(Cbc.Optimizer)
     #decision var 
     @variable(model , x[1:n,1:n],Bin)
     
     #symmetry constraints
        for i in 1:n
             for j in i+1:n
                   @constraint(model,x[i,j] == x[j,i])
             end        
        end 
        
        
        #no student is grouped with himself 
          for i in 1:n 
                @constraint(model , x[i,i] == 0)
          end
          
          
          
         @objective(model , Min , sum((M[i,j] == -1 ? M[i,j] : 0) for i in 1:n for j in 1:n if i != j ) +  sum((M[i,j] == 1 ? 1 - M[i,j] : 0) for i in 1:n for j in 1:n if i != j))
         
         optimize!(model)
         optimal_value = objective_value(model)
         println("Optimal value : ", optimal_value)
         
         
         
         #Get the decision variable values
         result = value.(x)
         return result 
         
         
         
         end 
         
         
         
    result = partition_students(n,M)
    println(result)     
         
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
          
                
