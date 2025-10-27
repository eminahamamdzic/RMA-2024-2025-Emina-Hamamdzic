#=
Primjer: Planira se proizvodnja tri tipa detrdţenta D1, D2 i D3. Sa trgovačkom mreţom je dogovorena
isporuka tačno 100 kg detrdţenta bez obzira na tip. Za uvoz odgovarajućeg repromaterijala planirano
su sredstva u iznosu od 110 $. Po jednom kilogramu detrdţenta, za proizvodnju detrdţenata D1, D2 i
D3 treba nabaviti repromaterijala u vrijednosti 2 $, 1.5 $ odnosno 0.5 $. TakoĎer je planirano da se za
proizvodnju uposle radnici sa angaţmanom od ukupno barem 120 radnih sati, pri čemu je za
proizvodnju jednog kilograma detrdţenata D1, D2 i D3 potrebno uloţiti respektivno 2 sata, 1 sat
odnosno 1 sat. Prodajna cijena detrdţenata D1, D2 i D3 po kilogramu respektivno iznosi 10 KM, 5 KM
odnosno 8 KM. Formirati matematski model iz kojeg se moţe odrediti koliko treba proizvesti svakog
od tipova detrdţenata da se pri tome ostvari maksimalna moguća zarada.
=#

using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK

m=Model(GLPK.Optimizer)

@variable(m, x1>=0)
@variable(m, x2>=0)
@variable(m, x3>=0)

@objective(m,Max, 10*x1+5*x2+8*x3)

@constraint(m, x1+x2+x3==100)
@constraint(m, 2*x1+1.5*x2+0.5*x3<=110)
@constraint(m, 2*x1+x2+x3>=120)

println(m)
optimize!(m)

println("Rjesenje: ")
println("x1: ", value(x1))
println("x2: ", value(x2))
println("x3: ", value(x3))

println("Maksimalna vrijednost funkcije cilja: ", objective_value(m));