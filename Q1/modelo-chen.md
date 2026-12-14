# Q1 — Modelo ER (Chen) — rascunho de trabalho

## Entidades e atributos
Identificadores a sublinhar no desenho; chave parcial com sublinhado tracejado.

- CLIENTE: id_cliente (ID), nome, email (único), telefone.
- EQUIPAMENTO: numero_serie (ID), tipo, marca, modelo.
- ORDEM_REPARACAO: id_ordem (ID), data_abertura, data_fecho (opcional), estado.
- INTERVENCAO (fraca): num_intervencao (chave parcial), descricao, data_intervencao.
- TECNICO: id_tecnico (ID), nome, email (único).
- ESPECIALIDADE: id_especialidade (ID), designacao (única).
- PECA: id_peca (ID), descricao, preco_unitario, stock.
- FORNECEDOR: id_fornecedor (ID), nome, nif (único).

## Relacionamentos
Cardinalidades (mín., máx.) junto da entidade a que dizem respeito.

| Entidade A | Cardinalidade A | Relação | Cardinalidade B | Entidade B | Atributos |
|---|---|---|---|---|---|
| CLIENTE | (0,N) | POSSUI | (1,1) | EQUIPAMENTO | — |
| EQUIPAMENTO | (0,N) | ORIGINA | (1,1) | ORDEM_REPARACAO | — |
| TECNICO | (0,N) | RESPONSAVEL | (1,1) | ORDEM_REPARACAO | — |
| ORDEM_REPARACAO | (0,N) | CONTEM (identificante) | (1,1) | INTERVENCAO | — |
| ESPECIALIDADE | (0,N) | AGRUPA | (1,1) | TECNICO | — |
| TECNICO (orientador) | (0,N) | ORIENTA | (0,1) | TECNICO (orientado) | — |
| INTERVENCAO | (1,N) | PARTICIPA | (0,N) | TECNICO | minutos_trabalhados, responsabilidade |
| INTERVENCAO | (0,N) | UTILIZA | (0,N) | PECA | quantidade |
| PECA | (1,N) | FORNECIDA_POR | (0,N) | FORNECEDOR | preco_compra, prazo_entrega_dias |

## Convenções para o desenho
Retângulos para entidades, elipses para atributos, losangos para relações. Dupla moldura para INTERVENCAO e CONTEM. Participação total nos extremos com mínimo 1 (linha dupla). Indicar papéis de ORIENTA. Não é permitida auto-orientação. Estado: aberta, em_reparacao, concluida ou cancelada.

## Q1.b — proposta a validar
As cardinalidades locais não relacionam o estado da ordem com a identidade do técnico responsável nas participações das suas intervenções. A regra pode ser validada por triggers ou lógica transacional que verifique essa existência ao concluir a ordem e em alterações posteriores relevantes. Deve ser rejeitada qualquer remoção que deixe uma ordem concluída sem participação do responsável.

## Próximo passo
Renderizar o diagrama Chen completo e verificar legibilidade e notação. Este ficheiro é apenas a especificação de apoio, não substitui o diagrama obrigatório. Registar a utilização de IA na declaração de entrega.
