# Questão 3 — Normalização e auditoria

## 3.a
**Chaves candidatas:** (id_ordem, num_intervencao, id_tecnico) e (id_ordem, num_intervencao, email_tecnico).

**Forma normal:** 1FN.

**Justificação:** Os atributos são atómicos, mas a relação não cumpre a 2FN, pois data_intervencao depende apenas de (id_ordem, num_intervencao), uma parte de ambas as chaves candidatas.

## 3.b
Dependências parciais: (id_ordem, num_intervencao) → data_intervencao; id_tecnico → nome_tecnico, id_especialidade, nome_especialidade (também determinadas por email_tecnico).
Dependência transitiva: id_tecnico → id_especialidade → nome_especialidade (também via email_tecnico).
A afirmação da IA é falsa: TECNICO_N viola a 3FN, pois id_especialidade não é superchave e nome_especialidade não é atributo primo.
