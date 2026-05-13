DELIMITER $$

CREATE PROCEDURE AUDITORIA_JUAN()
IN p_codigo_cliente INT (50),
IN p_forma_pago VARCHAR(50),
IN p_id_transaccion INT,
IN p_fecha_pago DATE,
IN p_total DECIMAL (15,2)

BEGIN

    INSERT INTO LOGS(MENSAJE)
    VALUES('Ejecutado desde JUAN con el procedimiento');

    CALL SP_INSERTAR_PAGO(
        4,
        'paybal',
        'ak-std-000023',
        SYSDATE(),
        300
    );

    CALL SP_INSERTAR_PAGO(
        4,
        'paybal',
        'ak-std-000028',
        SYSDATE(),
        400
    );

END $$

DELIMITER ;
/**********************************************************************/
/* ACTIVAR EVENTOS */
/**********************************************************************/
SET GLOBAL event_scheduler = ON;
/**********************************************************************/
/* EVENTO */
/**********************************************************************/
CREATE EVENT REVISION_JUAN
ON SCHEDULE EVERY 1 MINUTE
DO

CALL AUDITORIA_JUAN();

/**********************************************************************/
/* CONSULTAS */
/**********************************************************************/
SELECT * FROM LOGS;

SELECT * FROM pago;

SHOW EVENTS;

