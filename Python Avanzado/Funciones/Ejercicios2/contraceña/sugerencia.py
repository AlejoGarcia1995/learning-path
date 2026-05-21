import random, string

def generar_contrasena(
        longitud=12, mayusculas=True, minusculas=True, 
        numeros=True, caracteres_especiales=True):
    
    caracteres = ""
    if mayusculas:
        caracteres += string.ascii_uppercase
    if minusculas:
        caracteres += string.ascii_lowercase
    if numeros:
        caracteres += string.digits
    if caracteres_especiales:
        caracteres += string.punctuation
    if not caracteres:
        return ""
    return "".join(random.choice(caracteres) for _ in range(longitud))