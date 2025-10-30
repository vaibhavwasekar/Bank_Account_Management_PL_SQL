
CREATE OR REPLACE TRIGGER trg_bank
AFTER UPDATE ON bank_details
FOR EACH ROW
BEGIN 
    INSERT INTO bank_audit_log(
    account_no,
    old_name,new_name,
    old_mobile,new_mobile,
    old_address,new_address,
    action_by
 )
   VALUES(
   :OLD.account_no,
        :OLD.name, :NEW.name,
        :OLD.mobile_no, :NEW.mobile_no,
        :OLD.address, :NEW.address,
        USER -- automatically stores current Oracle username
    );
END;