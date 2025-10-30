

CREATE TABLE bank_details(
account_no NUMBER(20),
name VARCHAR2(20),
mobile_no NUMBER(10),
adhar_no NUMBER(20),
pan_no VARCHAR2(20),
address VARCHAR2(30)
);



CREATE TABLE bank_audit_log(
    log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_no NUMBER(20),
    old_name VARCHAR2(20),
    new_name VARCHAR2(20),
    old_mobile NUMBER(10),
    new_mobile NUMBER(10),
    old_address VARCHAR2(30),
    new_address VARCHAR2(30),
    action_date DATE DEFAULT SYSDATE,
    action_by VARCHAR2(20)
    );