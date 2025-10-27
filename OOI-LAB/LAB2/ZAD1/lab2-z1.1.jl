#= Primjer: Teretni brod prebacuje dvije vrste tereta. Zbog prirode tereta, za svaku utovarenu tonu prve
vrste tereta brodovlasnik treba platiti taksu od 500 KM, dok za svaku utovarenu tonu druge vrste tereta
brodovlasnik dobija “kaparu” (predujam) od 200 KM. Gotovina kojim brodovlasnik raspolaze na
početku utovara iznosi 3000 KM i brodovlasnik nema načina da u trenutku utovara nabavi veću
količinu novca. Naravno, novac koji se dobije kao predujam zbog utovara druge vrste tereta moze se
koristiti za plaćanje takse za prvu vrstu tereta. Utovar prve vrste tereta traje pola sata po toni, a druge
vrste tereta 15 minuta po toni. Ukupno vrijeme koje je na raspolaganju za utovar je najviše 12 sati, a u
jednom trenutku moţe se utovarati samo jedna vrsta tereta. Zarada od prevoza prve vrste tereta iznosi
2000 KM po toni, a od drugog 100 KM po toni, koja se isplaćuje po obavljenom prevozu (u ovaj iznos
nije uračunata ranije spomenuta “kapara”). Formirati matematski model iz kojeg se moţe odrediti koliko
treba utovariti svake vrste tereta tako da se njegovim transportom ostvari maksimalna zarada.
=#



using Pkg;
Pkg.add("JuMP")
Pkg.add("GLPK")
using JuMP, GLPK

m=Model(GLPK.Optimizer)
@variable(m, x1>=0)
@variable(m, x2>=0)


@objective(m,Max, (2000-500) *x1 +(200+100) *x2)

@constraint(m, constraint1, 500 *x1-200 *x2==3000)
@constraint(m, constraint2, 30 *x1-15 *x2 <= 12*60)


println(m)
optimize!(m)

println("Rjesenja: ")

println("x1: ", value(x1))
println("x2: ", value(x2))

println("Maksimalna vrijednost funkcije cilja: ", objective_value(m));


