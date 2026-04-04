% =========================
% KNOWLEDGE BASE
% =========================

% ---- ПАЦИЕНТЫ ----
patient(p1).
patient(p2).
patient(p3).
patient(p4).
patient(p5).
patient(p6).
patient(p7).

% ---- СИМПТОМЫ ----
symptom(p1, fever).
symptom(p1, cough).
symptom(p1, fatigue).

symptom(p2, headache).
symptom(p2, nausea).
symptom(p2, sensitivity_light).

symptom(p3, fever).
symptom(p3, rash).
symptom(p3, fatigue).

symptom(p4, cough).
symptom(p4, chest_pain).
symptom(p4, fatigue).
symptom(p4, fever).

symptom(p5, nausea).
symptom(p5, dizziness).
symptom(p5, weakness).

symptom(p6, fever).
symptom(p6, cough).
symptom(p6, loss_of_smell).

symptom(p7, sore_throat).
symptom(p7, cough).
symptom(p7, fatigue).

% ---- ВСЕ СИМПТОМЫ ----
symptom_type(fever).
symptom_type(cough).
symptom_type(fatigue).
symptom_type(headache).
symptom_type(nausea).
symptom_type(dizziness).
symptom_type(rash).
symptom_type(chest_pain).
symptom_type(sensitivity_light).
symptom_type(loss_of_smell).
symptom_type(weakness).
symptom_type(sore_throat).

% ---- ДИАГНОЗЫ ----
disease(flu).
disease(migraine).
disease(measles).
disease(pneumonia).
disease(poisoning).
disease(covid19).
disease(cold).

% ---- ПРАВИЛА (основные симптомы) ----
rule(flu, [fever, cough, fatigue]).
rule(migraine, [headache, nausea, sensitivity_light]).
rule(measles, [fever, rash]).
rule(pneumonia, [cough, chest_pain, fatigue]).
rule(poisoning, [nausea, dizziness, weakness]).
rule(covid19, [fever, cough, loss_of_smell]).
rule(cold, [cough, sore_throat, fatigue]).

% ---- КРИТИЧЕСКИЕ СИМПТОМЫ ----
critical(fever).
critical(chest_pain).
critical(loss_of_smell).