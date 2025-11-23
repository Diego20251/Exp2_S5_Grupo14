-- [CASO 1] Listado de clientes dependientes (contador o vendedor)
SELECT 
  TO_CHAR(c.numrun) || '-' || c.dvrun AS "RUT Cliente",
  INITCAP(c.pnombre) || ' ' || INITCAP(c.appaterno) AS "Nombre Cliente",
  UPPER(po.nombre_prof_ofic) AS "Profesion Cliente",
  TO_CHAR(c.fecha_inscripcion, 'DD-MM-YYYY') AS "Fecha de inscripcion",
  c.direccion AS "Direccion Cliente"
FROM CLIENTE c
JOIN PROFESION_OFICIO po ON c.cod_prof_ofic = po.cod_prof_ofic
WHERE c.cod_prof_ofic IN (13, 18)
  AND EXTRACT(YEAR FROM c.fecha_inscripcion) >
      (SELECT ROUND(AVG(EXTRACT(YEAR FROM fecha_inscripcion))) FROM CLIENTE)
ORDER BY c.numrun ASC;

-- [CASO 2] Listado de clientes para aumento de crédito
SELECT 
  c.numrun || '-' || c.dvrun AS "RUT_CLIENTE",
  TRUNC(MONTHS_BETWEEN(SYSDATE, c.fecha_nacimiento)/12) AS EDAD,
  TO_CHAR(
    (SELECT MAX(a.cupo_disp_compra)
     FROM TARJETA_CLIENTE a
     WHERE a.numrun = c.numrun),
    'L999G999G999'
  ) AS "CUPO_DISPONIBLE_COMPRA",
  UPPER(tc.nombre_tipo_cliente) AS "TIPO_CLIENTE"
FROM CLIENTE c
JOIN TIPO_CLIENTE tc ON c.cod_tipo_cliente = tc.cod_tipo_cliente
ORDER BY EDAD ASC;