% --- Facts: disease and suggested diet ---
diet(flu, 'Drink warm fluids, eat soups and fruits rich in Vitamin C.').
diet(cold, 'Take ginger tea, honey, and light warm meals.').
diet(malaria, 'Eat iron-rich foods, fruits, and stay hydrated.').
diet(diabetes, 'Avoid sugar, eat whole grains and green vegetables.').
diet(typhoid, 'Eat soft, easily digestible food and drink boiled water.').

% --- Ask user for disease ---
start :-
    write('Enter your disease (flu/cold/malaria/diabetes/typhoid): '),
    read(Disease),
    ( diet(Disease, Advice) ->
        write('Recommended diet: '), write(Advice)
    ; write('No diet information available for this disease.')
    ), nl.
