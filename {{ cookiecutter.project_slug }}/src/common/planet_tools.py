def is_planet(planet: str) -> str:
    if planet.lower() == 'pluto':
        print("Pluto isn't a planet anymore.")
        return False
    
    if planet.lower() in ['mercury', 'venus', 'earth', 'mars', 'jupiter', 'saturn', 'uranus', 'neptune']:
        print(f"{planet} is a planet.")
        return True
    
    print(f"I don't know about {planet}. It isn't a planet around here.")
    return False
