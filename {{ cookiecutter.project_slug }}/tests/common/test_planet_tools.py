from common.planet_tools import is_planet

def test_is_planet_with_valid_planets():
    assert is_planet("Earth") is True
    assert is_planet("Mars") is True
    assert is_planet("Jupiter") is True

def test_is_planet_with_invalid_planets():
    assert is_planet("Pluto") is False
    assert is_planet("Sun") is False
    assert is_planet("Moon") is False
