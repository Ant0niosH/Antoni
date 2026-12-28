#Antoni Handschuh
#Czy podany trójkąt istnieje

bokA = int(input("Podaj bok a: "))
bokB = int(input("Podaj bok b: "))
bokC = int(input("Podaj bok c: "))
#po posortowaniu c jest zawsze najdłuższym bokiem
a, b, c = sorted([bokA, bokB, bokC])

if a <= 0:
    print("Podałeś błędne wymiary boków.")
elif a + b <= c:
    print("Trójkąt o podanych wymiarach nie istnieje.")
else:
    if a == c:
        print("Trójkąt jest równoboczny")
    elif a == b or b == c:
        print("Trójkąt jest równoramienny")
    else:
        print("Trójkąt jest różnoboczny")

    #twierdzenie Pitagorasa rozstrzyga o rodzaju kątów
    if a**2 + b**2 == c**2:
        print("Trójkąt prostokątny")
    elif a**2 + b**2 > c**2:
        print("Trójkąt ostrokątny")
    else:
        print("Trójkąt rozwartokątny")

    #pole ze wzoru Herona
    obwod = a + b + c
    p = obwod / 2
    pole = (p * (p-a) * (p-b) * (p-c)) ** 0.5
    print("Obwód wynosi =", obwod)
    print("Pole wynosi =", pole)
