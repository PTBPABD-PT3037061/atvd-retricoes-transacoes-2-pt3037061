-- Questão 01. Crie um SCHEMA chamado avaliacaocontinua no seu banco de dados
CREATE SCHEMA avaliacaocontinua;

-- Questão 02. Crie a tabela company com os atributos company_name e city.
-- Restrição not null e chave primária para company_name.
CREATE TABLE avaliacaocontinua.company (
    company_name VARCHAR(100) NOT NULL PRIMARY KEY,
    city VARCHAR(100)
);


-- Questão 03. Crie a tabela employee com os atributos person_name, street e city.
-- Restrição not null e chave primária para person_name.
CREATE TABLE avaliacaocontinua.employee (
    person_name VARCHAR(100) NOT NULL PRIMARY KEY,
    street VARCHAR(150),
    city VARCHAR(100)
);


-- Questão 04. Crie a tabela manages com os atributos person_name e manager_name.
-- Restrição not null e chave primária para person_name.
CREATE TABLE avaliacaocontinua.manages (
    person_name VARCHAR(100) NOT NULL PRIMARY KEY,
    manager_name VARCHAR(100)
);


-- Questão 05. Crie a tabela works com os atributos person_name, company_name e salary.
-- Restrição not null para person_name e company_name. Chave primária para person_name.
CREATE TABLE avaliacaocontinua.works (
    person_name VARCHAR(100) NOT NULL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2)
);


-- Questão 06. Crie a integridade referencial entre a relação works e a relação employee.
-- Atributo person_name da relação works deverá existir na relação employee (Update/Delete em cascata).
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_employee 
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;


-- Questão 07. Crie a integridade referencial entre a relação works e a relação company.
-- Atributo company_name da relação works deverá existir na relação company (Update/Delete em cascata).
ALTER TABLE avaliacaocontinua.works
ADD CONSTRAINT FK_works_company 
FOREIGN KEY (company_name) REFERENCES avaliacaocontinua.company(company_name)
ON UPDATE CASCADE
ON DELETE CASCADE;


-- Questão 08. Crie a integridade referencial entre a relação manages e a relação employee.
-- Atributo person_name da relação manages deverá existir na relação employee (Update/Delete em cascata).
ALTER TABLE avaliacaocontinua.manages
ADD CONSTRAINT FK_manages_employee 
FOREIGN KEY (person_name) REFERENCES avaliacaocontinua.employee(person_name)
ON UPDATE CASCADE
ON DELETE CASCADE;
