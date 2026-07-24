SET serveroutput ON
BEGIN
  FOR row IN 1..3
  LOOP
    FOR column IN 1..row
    LOOP
      DBMS_OUTPUT.PUT(' *');
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
=====================================================================================
SET serveroutput ON
BEGIN
  FOR row IN 1..4
  LOOP
    FOR column IN 1..row
    LOOP
      DBMS_OUTPUT.PUT(' #');
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
=======================================================================================

SET SERVEROUTPUT ON
DECLARE
BEGIN
  FOR r IN 1..4
  LOOP
    FOR c IN 1..r
    LOOP
      DBMS_OUTPUT.PUT(' ' || (r + c));
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;

==================================================================================
SET serveroutput ON
DECLARE
  n NUMBER(10):=1;
BEGIN
  FOR roww IN 1..3
  LOOP
    FOR col IN 1..roww
    LOOP
      DBMS_OUTPUT.PUT(' '||n);
      n:=n+2;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
=======================================================
SET serveroutput ON
BEGIN
  FOR row IN 1..4
  LOOP
    IF mod(row,2) =0 THEN
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' *');
      END LOOP;
    ELSE
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' #');
      END LOOP;
    END IF;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
=====================================================================================
SET serveroutput ON
DECLARE
  n NUMBER(10):=1;
BEGIN
  FOR row IN 1..4
  LOOP
    IF mod(row,2) =1 THEN
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' '||n);
        n:=n+1;
      END LOOP;
      n:=n+4;
    ELSE
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' #');
      END LOOP;
    END IF;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
====================================================
SET serveroutput ON
DECLARE
  n NUMBER(10):=1;
BEGIN
  FOR row IN 1..4
  LOOP
    IF mod(row,2) =1 THEN
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' '||n);
        n:=n+1;
      END LOOP;
      n:=n+4;
    ELSE
      FOR column IN 1..row
      LOOP
        DBMS_OUTPUT.PUT(' *');
      END LOOP;
    END IF;
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
================================================================================
SET serveroutput ON
DECLARE
  n NUMBER(10):=1;
BEGIN
  FOR row IN 1..3
  LOOP
    FOR column IN 1..row
    LOOP
      IF mod(column,2) =1 THEN
        DBMS_OUTPUT.PUT(n||' ');
      ELSE
        DBMS_OUTPUT.PUT('*  ');
          END IF;
      END LOOP;
  
    DBMS_OUTPUT.PUT_LINE(' ');
    n:=n+1;
  END LOOP;
END;
