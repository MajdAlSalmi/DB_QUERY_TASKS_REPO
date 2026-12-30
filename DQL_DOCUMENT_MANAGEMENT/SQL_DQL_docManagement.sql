USE DocumentManagementDB

SET IDENTITY_INSERT role ON;
INSERT INTO role (role_id, role_name) VALUES
(1, 'Administrator'), (2, 'Manager'), (3, 'Employee');
SET IDENTITY_INSERT role OFF;

SET IDENTITY_INSERT department ON;
INSERT INTO department (department_id, department_name) VALUES
(1, 'Finance'), (2, 'IT');
SET IDENTITY_INSERT department OFF;

SET IDENTITY_INSERT [user] ON;
INSERT INTO [user] (user_id, role_id, department_id, first_name, last_name, email, password_hash) VALUES
(1, 1, 2, 'Ana',  'User1', 'ana@example.com',  'hash1'),
(2, 2, 1, 'Ben',  'User2', 'ben@example.com',  'hash2'),
(3, 3, 1, 'Cara', 'User3', 'cara@example.com', 'hash3'),
(4, 3, 2, 'Dan',  'User4', 'dan@example.com',  'hash4');
SET IDENTITY_INSERT [user] OFF;

SET IDENTITY_INSERT folder ON;
INSERT INTO folder (folder_id, department_id, parent_folder_id, created_by, folder_name, folder_path) VALUES
(100, 1, NULL, 2, 'Reports',  '/Reports'),
(101, 1, 100,  2, '2026',     '/Reports/2026'),
(102, 2, NULL, 1, 'Policies', '/Policies'),
(103, 1, 100,  2, 'Archives', '/Reports/Archives');
SET IDENTITY_INSERT folder OFF;

SET IDENTITY_INSERT document ON;
INSERT INTO document (document_id, folder_id, created_by, title, current_version_no) VALUES
(200, 101, 2, 'Annual Report', 2),
(201, 102, 1, 'IT Policy',     1),
(202, 103, 2, 'Budget',        0);
SET IDENTITY_INSERT document OFF;

SET IDENTITY_INSERT document_version ON;
INSERT INTO document_version (version_id, document_id, uploaded_by, version_number,
    file_name, file_path, file_type, file_size_bytes, checksum) VALUES
(300, 200, 2, 1, 'annual_v1.pdf', '/files/annual_v1.pdf', 'pdf', 1024, REPLICATE('a', 64)),
(301, 200, 2, 2, 'annual_v2.pdf', '/files/annual_v2.pdf', 'pdf', 2048, REPLICATE('b', 64)),
(302, 201, 1, 1, 'policy_v1.pdf', '/files/policy_v1.pdf', 'pdf', 1024, REPLICATE('c', 64));
SET IDENTITY_INSERT document_version OFF;

INSERT INTO document_share (document_id, user_id, permission_level, shared_by, shared_at, expires_at) VALUES
(200, 3, 'View', 2, CURRENT_TIMESTAMP, NULL),
(201, 2, 'Edit', 1, CURRENT_TIMESTAMP, NULL),
(202, 4, 'View', 2, '2026-01-01', '2026-02-01');  -- expired

SET IDENTITY_INSERT document_lock ON;
INSERT INTO document_lock (lock_id, document_id, locked_by) VALUES
(400, 201, 2);
SET IDENTITY_INSERT document_lock OFF;

-----------------------------------------------------

SELECT * FROM [user]

SELECT folder_name AS folder_name 
FROM folder
ORDER BY folder_name ASC


SELECT * FROM folder

