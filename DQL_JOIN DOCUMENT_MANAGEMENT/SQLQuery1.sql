--QT1
SELECT title,folder_name
FROM document DOCUMENT INNER JOIN folder FOLDER
ON DOCUMENT.folder_id=FOLDER.folder_id


--QT2
SELECT title,folder_name,department_name
FROM document DOCUMENT 
INNER JOIN folder FOLDER ON DOCUMENT.folder_id=FOLDER.folder_id
INNER JOIN department DEPARTMENT ON DEPARTMENT.department_id =FOLDER.department_id


--QT3
SELECT folder_name, title
FROM folder FOLDER LEFT JOIN document DOCUMENT
ON FOLDER.folder_id=DOCUMENT.folder_id


--QT4
SELECT folder_name, title
FROM folder FOLDER LEFT JOIN document DOCUMENT
ON FOLDER.folder_id=DOCUMENT.folder_id
WHERE document_id IS NULL

--QT5
SELECT email, permission_level
FROM document_share DOCUMENT_SHARE RIGHT JOIN [user] USERS  
ON USERS.user_id=DOCUMENT_SHARE.user_id


--QT6
SELECT folder_name,title
FROM folder FOLDER FULL OUTER JOIN document DOCUMENT
ON  FOLDER.folder_id=DOCUMENT.folder_id

--QT7
SELECT role_name, department_name 
FROM role CROSS JOIN department 

--QT8
SELECT f1.folder_name AS [Child folder name], f2.folder_name
FROM folder f1 JOIN folder f2
ON f1.folder_id=f2.folder_id


--QT9
SELECT group_name,email AS [member email],group_role
FROM group_member gm 
JOIN user_group ug 
ON gm.group_id=ug.group_id
JOIN [user] [USER]
ON gm.user_id=[USER].user_id


--QT10
SELECT title, version_number, email AS [UPLOADER EMAIL], department_name AS [UPLOADER DEPARTMENT]
FROM [user] [USER]
JOIN department DEPARTMENT
ON [USER].department_id=DEPARTMENT.department_id
JOIN document_version DOCUMENT_VERSION 
ON DOCUMENT_VERSION.uploaded_by=user_id
JOIN document DOCUMENT
ON DOCUMENT.document_id=DOCUMENT_VERSION.document_id


--QT11
SELECT title, u1.email AS [SHARE RECIPIENT EMAIL], u2.email AS [LOCK HOLDER EMAIL]
FROM document DOCUMENT LEFT JOIN [USER] u1
ON DOCUMENT.created_by=u1.user_id
JOIN [USER] u2
ON DOCUMENT.created_by=u2.user_id


--QT12
SELECT DOCUMENT.document_id, title, email, DOCUMENT_SHARE.is_active, permission_level
FROM document DOCUMENT
LEFT JOIN document_share DOCUMENT_SHARE
ON DOCUMENT.document_id=DOCUMENT_SHARE.document_id AND DOCUMENT_SHARE.is_active=1
LEFT JOIN [user] [USER]
ON [USER].user_id=DOCUMENT_SHARE.user_id
ORDER BY DOCUMENT.document_id




