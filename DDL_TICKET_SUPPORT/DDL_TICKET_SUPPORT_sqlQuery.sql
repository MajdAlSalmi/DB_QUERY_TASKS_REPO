CREATE TABLE role(

role_id INT PRIMARY KEY IDENTITY(1,1),
role_name VARCHAR(50) UNIQUE,
description VARCHAR(255),
created_at DATETIME2

);


CREATE TABLE userTable(


user_id INT PRIMARY KEY IDENTITY(1,1),
role_id INT,
first VARCHAR(50),
last VARCHAR(50),
email VARCHAR(100) UNIQUE,
password_hash VARCHAR(255),
phone VARCHAR(20),
is_active BIT DEFAULT(0),
created_at DATETIME2,
FOREIGN KEY(role_id) REFERENCES role(role_id)
);

CREATE TABLE customer_profile(


 profile_id INT PRIMARY KEY, 
 user_id INT, 
company_name VARCHAR(150), 
country VARCHAR(80), 
preferred_language VARCHAR(30), 
created_at DATETIME2,
FOREIGN KEY(user_id) REFERENCES userTable(user_id)

);


CREATE TABLE ticket_category(


 category_id INT PRIMARY KEY, 
 category_name VARCHAR(100) UNIQUE, 
description VARCHAR(255), 
parent_category_id INT NULL, 
is_active BIT DEFAULT(0),
FOREIGN KEY(parent_category_id) REFERENCES ticket_category(category_id)


);




CREATE TABLE ticket(

ticket_id INT PRIMARY KEY, 
ticket_number VARCHAR(30) UNIQUE, 
requester_id INT, 
category_id INT, 
subject VARCHAR(150), 
description TEXT, channel VARCHAR, priority VARCHAR, status VARCHAR, 
created_at DATETIME2, 
updated_at DATETIME2,
closed_at DATETIME2,
FOREIGN KEY(requester_id) REFERENCES userTable(user_id), FOREIGN KEY(category_id) REFERENCES ticket_category(category_id),
);

CREATE TABLE ticket_assignment(

 assignment_id INT PRIMARY KEY, 
 ticket_id INT UNIQUE, 
 agent_id INT UNIQUE, 
 assigned_by INT UNIQUE, 
 assigned_at DATETIME2, 
responsibility VARCHAR(50), 
is_active BIT DEFAULT(0),
FOREIGN KEY(ticket_id) REFERENCES ticket(ticket_id), FOREIGN KEY(agent_id) REFERENCES userTable(user_id), FOREIGN KEY(assigned_by)  REFERENCES userTable(user_id)
);


CREATE TABLE tag(


 tag_id INT PRIMARY KEY, 
 tag_name VARCHAR(50) UNIQUE, 
 description VARCHAR(255), 
 created_at DATETIME2
 


);


CREATE TABLE ticket_tag(


 ticket_tag_id INT PRIMARY KEY, 
 ticket_id INT UNIQUE, 
 tag_id INT UNIQUE, 
 tagged_by INT UNIQUE, 
 tagged_at DATETIME2
 FOREIGN KEY(ticket_id) REFERENCES ticket(ticket_id), FOREIGN KEY(tag_id) REFERENCES tag(tag_id), FOREIGN KEY(tagged_by) REFERENCES userTable(user_id)


);


CREATE TABLE ticket_message(

message_id INT PRIMARY KEY, 
ticket_id INT, 
author_id INT, 
message_body TEXT, 
is_internal BIT DEFAULT(0), 
created_at DATETIME2, 
updated_at DATETIME2

FOREIGN KEY(ticket_id) REFERENCES ticket(ticket_id), FOREIGN KEY(author_id) REFERENCES userTable(user_id)
);


CREATE TABLE ticket_attachement(




 attachment_id INT PRIMARY KEY, 
 message_id INT, 
 uploaded_by INT, file_name VARCHAR(255), 
 file_path VARCHAR(500), 
file_type VARCHAR(50), 
file_size_bytes BIGINT, 
uploaded_at DATETIME2


FOREIGN KEY(message_id) REFERENCES ticket_message(message_id), FOREIGN KEY(uploaded_by) REFERENCES userTable(user_id)


);







