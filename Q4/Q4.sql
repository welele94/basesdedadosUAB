CREATE TABLE ORDEM_T (
    id_ordem INT NOT NULL,
    PRIMARY KEY (id_ordem)
) ENGINE=InnoDB;

CREATE TABLE TECNICO_T (
    id_tecnico INT NOT NULL,
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_tecnico),
    UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE INTERVENCAO_T (
    id_ordem INT NOT NULL,
    num_intervencao INT NOT NULL,
    data_intervencao DATE NOT NULL,
    PRIMARY KEY (id_ordem, num_intervencao),
    FOREIGN KEY (id_ordem) REFERENCES ORDEM_T (id_ordem),
    CHECK (num_intervencao > 0)
) ENGINE=InnoDB;

CREATE TABLE PARTICIPACAO_T (
    id_ordem INT NOT NULL,
    num_intervencao INT NOT NULL,
    id_tecnico INT NOT NULL,
    minutos_trabalhados INT NOT NULL,
    responsabilidade VARCHAR(40) NOT NULL,
    PRIMARY KEY (id_ordem, num_intervencao, id_tecnico),
    FOREIGN KEY (id_ordem, num_intervencao)
        REFERENCES INTERVENCAO_T (id_ordem, num_intervencao),
    FOREIGN KEY (id_tecnico) REFERENCES TECNICO_T (id_tecnico),
    CHECK (minutos_trabalhados > 0)
) ENGINE=InnoDB;
