def validar_contrasena(contrasena):
    if len(contrasena) < 8:
        return False
    
    if not any(c.isupper() for c in contrasena):
        return False
    
    if not any(c.islower() for c in contrasena):
        return False
    
    if not any(c.isdigit() for c in contrasena):
        return False
    
    if not any(c in "!@#$%^&*()_+-=[]{}|;:,.<>?/" for c in contrasena):
        return False
    
    return True
