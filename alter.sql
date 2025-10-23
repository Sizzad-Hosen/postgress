SELECT from person;



ALTER Table person
ADD COLUMN email VARCHAR(50) DEFAULT 'default@gmail.com' NOT NULL;

INSERT INTO person
VALUES (80, 'sizzad', 'hosen', 22, false, '2003-12-12', 'sizzadhosen@gmail.com');

ALTER TABLE person
 RENAME COLUMN age to person_age;
  
ALTER TABLE person
 ALTER COLUMN person_age set NOT NULL;
  
  
ALTER TABLE person
 ALTER COLUMN person_age drop NOT NULL;
  
ALTER TABLE person
ADD constraint person_person_age UNIQUE(person_age);

  
ALTER TABLE person
DROP constraint person_person_age;

  
