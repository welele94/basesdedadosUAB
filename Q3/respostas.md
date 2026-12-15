# Questão 3 — Normalização e auditoria

## 3.a
Chaves candidatas: (id_ordem, num_intervencao, id_tecnico) e (id_ordem, num_intervencao, email_tecnico).
A relação está na 1FN, pois os atributos são atómicos, mas existem dependências parciais de atributos não primos, violando a 2FN.

## 3.b
Dependências parciais: (id_ordem, num_intervencao) → data_intervencao; id_tecnico → nome_tecnico, id_especialidade, nome_especialidade (também determinadas por email_tecnico).
Dependência transitiva: id_tecnico → id_especialidade → nome_especialidade (também via email_tecnico).
A afirmação da IA é falsa: TECNICO_N viola a 3FN, pois id_especialidade não é superchave e nome_especialidade não é atributo primo.
