SELECT *from employees;

CREATE OR REPLACE FUNCTION delete_emp()
RETURNS void
AS $$
    DELETE FROM employees WHERE employee_id = 30;
$$ LANGUAGE SQL;


SELECT delete_emp();
CREATE OR REPLACE FUNCTION delete_emp_by_id(emp_id INT)
RETURNS void
AS $$
    DELETE FROM employees WHERE employee_id = emp_id;
$$ LANGUAGE SQL;
SELECT delete_emp_by_id(3);
