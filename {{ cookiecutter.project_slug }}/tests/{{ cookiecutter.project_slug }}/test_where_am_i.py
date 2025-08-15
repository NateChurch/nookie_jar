import os
import pytest

from {{ cookiecutter.project_slug }}.where_am_i import planet_finder


def test_planet_finder():
    result = planet_finder()
    assert isinstance(result, str)
    assert result in ["Earth", "Mars", "Venus", "Jupiter", "Saturn", "Uranus", "Neptune"], f"Unexpected planet: {result}"


