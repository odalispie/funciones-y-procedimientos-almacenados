CREATE TABLE customers (
    id_user SERIAL PRIMARY KEY, 
    fname VARCHAR NOT NULL, 
    lname VARCHAR NOT NULL, 
    balance NUMERIC(10, 2) NOT NULL
);

INSERT INTO customers (fname, lname, balance)
VALUES 
    ('Wascar', 'Torres', 20000),
    ('Tamas', 'Peña', 1000),
    ('Clara Ines', 'Guzman', 3000);


CREATE OR REPLACE FUNCTION capturar_balance(p_id INT) 
RETURNS NUMERIC AS $$ 
DECLARE 
    current_balance NUMERIC; 
BEGIN 
    SELECT balance INTO current_balance FROM customers WHERE id_user = p_id; 
    
    IF current_balance IS NULL THEN 
        RAISE EXCEPTION 'Este usuario no existe'; 
    END IF; 
    
    RETURN current_balance; 
END; 
$$ LANGUAGE plpgsql;


CREATE OR REPLACE PROCEDURE transferir_fondos(origin INT, destino INT, monto NUMERIC) 
LANGUAGE plpgsql AS $$ 
DECLARE 
    origin_balance NUMERIC; 
BEGIN 
    
    SELECT balance INTO origin_balance FROM customers WHERE id_user = origin; 
    
    
    IF origin_balance IS NULL THEN 
        RAISE EXCEPTION 'Usuario origen no existe'; 
    END IF;

  
    IF origin_balance < monto THEN 
        RAISE EXCEPTION 'Fondos insuficientes'; 
    END IF; 

  
    UPDATE customers SET balance = balance - monto WHERE id_user = origin; 
    
    
    UPDATE customers SET balance = balance + monto WHERE id_user = destino; 
    
    COMMIT; 
END; 
$$;


SELECT capturar_balance(1);

-
CALL transferir_fondos(1, 2, 50000);


SELECT * FROM customers;

SELECT capturar_balance(25);
