def silnia(x):
    if x == 0:
        return 1
    else:
        return x*silnia(x-1) #funkca wywołuje samą siebie z parametrem o 1 mniejszym
print("Obliczanie silni ver 3 z funkcja REKURENCYJNIE")
n=int(input("Podaj liczbę naturalną: "))
if n < 0:
    print("Podałeś liczbę ujemna")
else:
    wynik=silnia(n)
    print(n,"! = ",wynik)

input("Naciśnij enter")
