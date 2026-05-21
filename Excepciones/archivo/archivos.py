try:
    with open("cats.txt") as gatos:
        michis = gatos.read()
        print(michis)

    with open("dogs.txt") as perros:
        firulais = perros.read()
        print(firulais)

except FileNotFoundError:
    pass    

