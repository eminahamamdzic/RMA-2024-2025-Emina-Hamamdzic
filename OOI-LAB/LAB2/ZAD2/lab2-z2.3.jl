#=
Neka fabrika proizvodi geveznice i kataklingere, pri čemu je prodajna cijena geveznica 150 KM po 
kubnom metru, a kataklingera 40 KM po kilogramu. Za proizvodnju jednog kubnog metra geveznica 
potrebna su 3 kilograma cincozni i 9 vrećica šnaus-mufni, dok su za proizvodnju jednog kilograma 
kataklingera potrebna 2 litra kalamute i 4 vrećice šnaus-mufni. Fabrika raspolaže zalihama od 36 kilograma 
cincozni, 54 litara kalamute i 144 vrećice šnaus-mufni. Potrebno je naći optimalni plan proizvodnje koji će 
maksimizirati moguću zaradu koja će se ostvariti prodajom, u skladu sa raspoloživim zalihama.
=#


using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK

m=Model(GLPK.Optimizer)
@variable(m, x1>=0)
@variable(m, x2>=0)



@objective(m,Max,150 *x1+ 40* x2)

@constraint(m, constraint1,3 *x1 <=36)
@constraint(m, constraint2,9*x1 + 4*x2 <=144)
@constraint(m, constraint3, 2 *x2 <=54)



println(m)
optimize!(m)

println("Rjesenja: ")

println("x1: ", value(x1))
println("x2: ", value(x2))

println("Maksimalna vrijednost funkcije cilja: ", objective_value(m));
