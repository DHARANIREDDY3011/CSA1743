% Facts about fruit and their colors
color(apple, red).
color(banana, yellow).
color(grape, purple).
color(orange, orange).
color(watermelon, green).
color(blueberry, blue).
color(mango, yellow).
color(guava, green).

% Rule to find color of a fruit
fruit_color(Fruit, Color) :-
    color(Fruit, Color).
