from {{ cookiecutter.project_slug }}.where_am_i import planet_finder
from common.planet_tools import is_planet

def hello_world():
    current_planet = planet_finder() | "World"
    if is_planet(current_planet):
        print(f"Hello {current_planet}!")


    

    