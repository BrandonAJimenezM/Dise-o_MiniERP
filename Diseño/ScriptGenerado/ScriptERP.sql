/*==============================================================*/
/* DBMS name:      MySQL 5.0                                    */
/* Created on:     28/3/2026 1:03:02                            */
/*==============================================================*/


drop table if exists EMPLEADO;

drop table if exists PERSONA;

drop table if exists PROVINCIA;

/*==============================================================*/
/* Table: EMPLEADO                                              */
/*==============================================================*/
create table EMPLEADO
(
   CODIGO               char(15) not null,
   IDPROVINCIAEMPLEADO  int not null,
   CEDULA               varchar(15) not null,
   FECHA_INGRESO        date not null,
   CARGO                varchar(50) not null,
   DEPARTAMENTO         varchar(50) not null,
   SUELDO               numeric(8,0) not null,
   JORNADA              varchar(50) not null,
   OBSERVACIONES        varchar(200),
   ESTADO               varchar(50) not null,
   primary key (CODIGO)
);

/*==============================================================*/
/* Table: PERSONA                                               */
/*==============================================================*/
create table PERSONA
(
   CEDULA               varchar(15) not null,
   IDPROVINCIA          int not null,
   NOMBRE               varchar(50) not null,
   APELLIDO             varchar(50) not null,
   EMAIL                varchar(50) not null,
   OBSERVACIONES        varchar(200),
   IMAGEN               varchar(255),
   primary key (CEDULA)
);

/*==============================================================*/
/* Table: PROVINCIA                                             */
/*==============================================================*/
create table PROVINCIA
(
   IDPROVINCIA          int not null auto_increment,
   NOMBRE_PROVINCIA     varchar(50) not null,
   CAPITAL_PROVINCIA    varchar(50) not null,
   DESCRIPCION_PROVINCIA varchar(900) not null,
   POBLACION_PROVINCIA  varchar(50) not null,
   SUPERFICIE_PROVINCIA varchar(50) not null,
   LATITUD_PROVINCIA    varchar(50) not null,
   LONGITUD_PROVINCIA   varchar(50) not null,
   ID_REGION            varchar(10),
   primary key (IDPROVINCIA)
);

alter table EMPLEADO add constraint FK_PERTENECE foreign key (IDPROVINCIAEMPLEADO)
      references PROVINCIA (IDPROVINCIA) on delete restrict on update restrict;

alter table EMPLEADO add constraint FK_PUEDE_SER foreign key (CEDULA)
      references PERSONA (CEDULA) on delete restrict on update restrict;

alter table PERSONA add constraint FK_PERTENECEN foreign key (IDPROVINCIA)
      references PROVINCIA (IDPROVINCIA) on delete restrict on update restrict;

