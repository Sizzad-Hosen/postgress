CREATE OR REPLACE FUNCTION log_deleted_employee()
RETURNS TRIGGER
AS $$
BEGIN
    INSERT INTO deleted_employees (employee_id, employee_name, department_name)
    VALUES (OLD.employee_id, OLD.employee_name, OLD.department_name);
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION log_deleted_employee()
RETURNS TRIGGER
AS $$
BEGIN
    INSERT INTO deleted_employees (employee_id, employee_name, department_name)
    VALUES (OLD.employee_id, OLD.employee_name, OLD.department_name);
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;
