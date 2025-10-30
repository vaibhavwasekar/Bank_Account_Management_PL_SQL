
CREATE OR REPLACE PROCEDURE BANK_PRO(
  p_account_no NUMBER,
  p_activity VARCHAR2,
  p_new_data VARCHAR2
  )
  AS
  v_length VARCHAR2(100);
  v_count NUMBER;
  p_message VARCHAR2(100);
BEGIN
  SELECT COUNT(1) INTO v_count FROM bank_details WHERE account_no=p_account_no;
  
  IF v_count <> 0 THEN
  IF p_activity='ADDRESS' THEN
   SELECT LENGTH(p_new_data) INTO v_length FROM DUAL;
   
   IF v_length  <= 30 THEN
   UPDATE bank_details SET address=p_new_data WHERE account_no=p_account_no;
   DBMS_OUTPUT.PUT_LINE('YOUR ADDRESS UPDATE SUCSESSFULLY');
   ELSE
   DBMS_OUTPUT.PUT_LINE('ADDRESS LENGTH SHOULD BE 30');
   END IF;
  ELSIF p_activity='MOBILE' THEN
  SELECT LENGTH(p_new_data) INTO v_length from DUAL;
  
  IF v_length=10 THEN
  UPDATE bank_details SET mobile_no=p_new_data WHERE account_no=p_account_no;
  DBMS_OUTPUT.PUT_LINE('MOBILE NUMBER IS UPDATED SUCESSFULLY');
  ELSE
  DBMS_OUTPUT.PUT_LINE('ENTER 10 DIGIT NUMBER');
  END IF;
  
  ELSIF p_activity='ADHAR' THEN 
  SELECT LENGTH(p_new_data) INTO v_length FROM DUAL;
  
  IF v_length=12 THEN
  UPDATE bank_details SET adhar_no=p_new_data WHERE account_no=p_account_no;
  DBMS_OUTPUT.PUT_LINE('ADHAR UPDATED SUCESSFULLY');
  ELSE
  DBMS_OUTPUT.PUT_LINE('ENTER 12 DIGIT ADHAR NO');
  END IF;
  
  ELSIF p_activity='PAN' THEN
  SELECT LENGTH(p_new_data) INTO v_length FROM DUAL;
  
  IF v_length=10 THEN
  UPDATE bank_details SET pan_no=p_new_data WHERE account_no=p_account_no;
  DBMS_OUTPUT.PUT_LINE('PAN UPDATED SUCESSFULLY');
  ELSE
  DBMS_OUTPUT.PUT_LINE('ENTER 10 DIGIT PAN NO');
  END IF;
  
  ELSE
  
  DBMS_OUTPUT.PUT_LINE('INVALID ACTIVITY');
  END IF;
  ELSE
  DBMS_OUTPUT.PUT_LINE('ACCOUNT NO IS INVALID, PLEASE TRY AGAIN ');
  END IF;
  
  EXCEPTION
  WHEN OTHERS THEN
  DBMS_OUTPUT.PUT_LINE('DUE TO SOME TECHNICAL ERROR,UPDATE WAS NOT SUCESSFULL');
  END;
  
  
  ------
  
  
CREATE OR REPLACE PROCEDURE SHOW_ACCOUNTS 
IS
BEGIN
DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------------------------');

DBMS_OUTPUT.PUT_LINE('ACCOUNT_NO    |     NAME            |      MOBILE_NO |     ADHAR_NO    |     PAN_NO     |   ADDRESS');

DBMS_OUTPUT.PUT_LINE('---------------------------------------------------------------------------------------------------------------');

FOR rec IN (SELECT * FROM bank_details) LOOP
DBMS_OUTPUT.PUT_LINE( rec.account_no || ' | ' || 
            rec.name || ' | ' || 
            rec.mobile_no || ' | ' || 
            rec.adhar_no || ' | ' || 
            rec.pan_no || ' | ' || 
            rec.address);
 END LOOP;
 DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------------------------------------------');
 END;

------------


CREATE  OR REPLACE PROCEDURE ADD_ACCOUNT(
    p_account_no NUMBER,
    p_name VARCHAR2,
    p_mobile_no NUMBER,
    p_adhar_no VARCHAR2,
    p_pan_no VARCHAR2,
    p_address VARCHAR2
    )
AS
   v_count NUMBER;
BEGIN
   SELECT COUNT(1) 
   INTO v_count 
   FROM bank_details
   WHERE account_no=p_account_no;
   
   IF v_count>0 THEN
     DBMS_OUTPUT.PUT_LINE('ACCOUNT NO ALREADY EXITSS');
    ELSE
       INSERT INTO bank_details(account_no, name, mobile_no, adhar_no, pan_no, address)
        VALUES(p_account_no, p_name, p_mobile_no, p_adhar_no, p_pan_no, p_address);
     DBMS_OUTPUT.PUT_LINE('NEW ACCOUNT CREATED SUCCESSFULLY.');
    END IF;
    
    EXCEPTION 
    WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('ERROR:WHILE CREATING ACCOUNT:'||SQLERRM);
    END;
    
---------------------


CREATE OR REPLACE PROCEDURE DELETE_ACCOUNT(
      p_account_no NUMBER
  )
  AS
    v_count NUMBER;
 BEGIN
   SELECT COUNT(1)
    INTO v_count
    FROM bank_details
    WHERE account_no = p_account_no;
    
 IF v_count=0 then
 DBMS_OUTPUT.PUT_LINE('INVALID ACCOUNT NUMBER. NO RECORD FOUND');
 ELSE
   DELETE FROM bank_details
   WHERE account_no = p_account_no;
  DBMS_OUTPUT.PUT_LINE('ACCOUNT DELETED SUCCESSFULLY.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR WHILE DELETING ACCOUNT: ' || SQLERRM);
END;

------------