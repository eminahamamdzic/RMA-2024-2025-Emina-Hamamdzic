#=
Fabrika može proizvoditi tri proizvoda P1, P2 i P3, pri čemu se koriste tri sirovine S1, S2 i S3. Za 
proizvodnju prvog proizvoda koriste se dvije količinske jedinice prve i tri količinske jedinice druge 
sirovine. Za proizvodnju drugog proizvoda koriste se dvije količinske jedinice prve, tri količinske jedinice 
druge i jedna količinska jedinica treće sirovine. Za proizvodnju trećeg proizvoda potrebno je dvije 
količinske jedinice prve sirovine i jedna količinska jedinica treće sirovine. Dobit od jedne količinske 
jedinice prvog proizvoda je dvije novčane jedinice, od drugog tri novčane jedinice, a od trećeg jedna 
novčana jedinica. Ako su količine sirovina za planski period ograničene na četiri količinske jedinice za 
prvu sirovinu, dvije za drugu i tri za treću, potrebno je napraviti optimalni plan proizvodnje koji de uz 
zadana ograničenja ostvariti najveću novčanu dobit. =#

using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK

m=Model(GLPK.Optimizer)
@variable(m, x1>=0)
@variable(m, x2>=0)
@variable(m, x3>=0)

@objective(m,Max, 2 *x1+ 3 *x2+x3 )

@constraint(m, constraint1, 2* x1 +2 *x2 + 2*x3 <=4)
@constraint(m, constraint2,3* x1 + 3*x2 <=2)
@constraint(m, constraint3, x2 +x3 <=3)



println(m)
optimize!(m)

println("Rjesenja: ")

println("x1: ", value(x1))
println("x2: ", value(x2))
println("x3: ", value(x3))


println("Maksimalna vrijednost funkcije cilja: ", objective_value(m));
