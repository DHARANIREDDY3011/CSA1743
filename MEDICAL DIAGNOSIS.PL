% --- Facts ---
symptom(fever, flu).
symptom(cough, flu).
symptom(headache, flu).
symptom(sneezing, cold).
symptom(runny_nose, cold).
symptom(body_pain, malaria).
symptom(fever, malaria).

% --- Rule ---
disease(D) :- symptom(S1, D), symptom(S2, D), S1 \= S2, 
              write('You may have: '), write(D), nl.

% --- Example ---
% ?- symptom(fever, D).
% D = flu ; D = malaria.
%
% ?- disease(X).
