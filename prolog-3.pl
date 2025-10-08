% Facts: planet(Name, OrderFromSun, Diameter_km, Moons)
planet(mercury, 1, 4879, 0).
planet(venus, 2, 12104, 0).
planet(earth, 3, 12742, 1).
planet(mars, 4, 6779, 2).
planet(jupiter, 5, 139820, 79).
planet(saturn, 6, 116460, 82).
planet(uranus, 7, 50724, 27).
planet(neptune, 8, 49244, 14).

% Example rules
has_moons(X) :- planet(X, _, _, Moons), Moons > 0.
larger_than(X, Y) :- planet(X, _, DiameterX, _), planet(Y, _, DiameterY, _), DiameterX > DiameterY.
closer_to_sun(X, Y) :- planet(X, OrderX, _, _), planet(Y, OrderY, _, _), OrderX < OrderY.
