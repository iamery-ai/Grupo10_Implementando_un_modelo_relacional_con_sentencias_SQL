--CREACION DE TABLAS Y SUS RESPECTIVAS PK Y FK


CREATE TABLE MEDICO (
rut_med NUMBER(8) NOT NULL,
dv_med CHAR (1) NOT NULL,
pnombre VARCHAR2 (25) NOT NULL,
snombre VARCHAR2 (25),
papellido VARCHAR2 (25) NOT NULL,
sapellido VARCHAR2 (25),
especialidad VARCHAR2 (25) NOT NULL
);

ALTER TABLE MEDICO
ADD CONSTRAINT medico_pk
PRIMARY KEY (rut_med);


CREATE TABLE PACIENTE (
rut_pac VARCHAR2 (25) NOT NULL,
dv_pac CHAR (1) NOT NULL,
pnombre VARCHAR2 (25) NOT NULL,
snombre VARCHAR2 (25),
edad DATE NOT NULL,
telefono NUMBER (11) NOT NULL,
calle VARCHAR2 (25) NOT NULL,
numeracion NUMBER (5) NOT NULL,
comuna NUMBER (5) NOT NULL,
ciudad NUMBER (5) NOT NULL,
region NUMBER (5) NOT NULL
);

ALTER TABLE PACIENTE
ADD CONSTRAINT paciente_pk
PRIMARY KEY (rut_pac);




CREATE TABLE DIAGNOSTICO (
cod_diagnostico NUMBER(3) NOT NULL,
nombre VARCHAR2 (25) NOT NULL
);

ALTER TABLE DIAGNOSTICO
ADD CONSTRAINT diagnostico_pk
PRIMARY KEY (cod_diagnostico);




CREATE TABLE DIGITADOR (
id_digitador NUMBER(20) NOT NULL,
pnombre VARCHAR2 (25) NOT NULL,
papellido VARCHAR2 (25) NOT NULL
);

ALTER TABLE DIGITADOR
ADD CONSTRAINT digitador_pk
PRIMARY KEY (id_digitador);





CREATE TABLE MEDICAMENTO (
cod_medicamento NUMBER(7) NOT NULL,
nombre VARCHAR2 (25) NOT NULL,
tipo_medicamento NUMBER (3) NOT NULL,
via_administrar NUMBER (3) NOT NULL
);

ALTER TABLE MEDICAMENTO
ADD CONSTRAINT medicamento_pk
PRIMARY KEY (cod_medicamento);





CREATE TABLE RECETA (
cod_receta NUMBER(7) NOT NULL,
observaciones VARCHAR2 (500),
fecha_emision DATE NOT NULL,
fecha_vencimiento DATE,
id_digitador NUMBER (20),
pac_rut VARCHAR2 (25) NOT NULL,
id_diagnostico NUMBER (3) NOT NULL,
med_rut NUMBER (8) NOT NULL,
id_tipo_receta NUMBER (3) NOT NULL
);




ALTER TABLE RECETA
ADD CONSTRAINT receta_pk
PRIMARY KEY (cod_receta);

ALTER TABLE RECETA
ADD CONSTRAINT receta_paciente_fk
FOREIGN KEY (pac_rut)
REFERENCES PACIENTE (rut_pac);

ALTER TABLE RECETA
ADD CONSTRAINT receta_medico_fk
FOREIGN KEY (med_rut)
REFERENCES MEDICO (rut_med);

ALTER TABLE RECETA
ADD CONSTRAINT receta_diagnostico_fk
FOREIGN KEY (id_diagnostico)
REFERENCES DIAGNOSTICO (cod_diagnostico);

ALTER TABLE RECETA
ADD CONSTRAINT receta_digitador_fk
FOREIGN KEY (id_digitador)
REFERENCES DIGITADOR (id_digitador);





CREATE TABLE DOSIS (
id_medicamento NUMBER(7) NOT NULL,
id_receta NUMBER (7) NOT NULL,
descripcion_dosis VARCHAR2 (25) NOT NULL
);

ALTER TABLE DOSIS
ADD CONSTRAINT dosis_pk
PRIMARY KEY (id_medicamento, id_receta);

ALTER TABLE DOSIS
ADD CONSTRAINT dosis_medicamento_fk
FOREIGN KEY (id_medicamento)
REFERENCES MEDICAMENTO (cod_medicamento);

ALTER TABLE DOSIS
ADD CONSTRAINT dosis_receta_fk
FOREIGN KEY (id_receta)
REFERENCES RECETA (cod_receta);





CREATE TABLE BANCO (
cod_banco NUMBER(2) NOT NULL,
nombre VARCHAR2 (25) NOT NULL
);

ALTER TABLE BANCO
ADD CONSTRAINT banco_pk
PRIMARY KEY (cod_banco);




CREATE TABLE PAGO (
cod_boleta NUMBER(6) NOT NULL,
id_receta NUMBER (7) NOT NULL,
fecha_pago DATE NOT NULL,
monto_total NUMBER (10,2) NOT NULL,
metodo_pago NUMBER (4) NOT NULL,
id_banco NUMBER (2)
);


ALTER TABLE PAGO
ADD CONSTRAINT pago_pk
PRIMARY KEY (cod_boleta);

ALTER TABLE PAGO
ADD CONSTRAINT pago_receta_fk
FOREIGN KEY (id_receta)
REFERENCES RECETA (cod_receta);

ALTER TABLE PAGO
ADD CONSTRAINT pago_banco_fk
FOREIGN KEY (id_banco)
REFERENCES BANCO (cod_banco);


--CASO 1

-- 1.






