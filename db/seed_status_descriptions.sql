INSERT INTO `status_descriptions` (`id`,`key`,label,description) VALUES
(1,'active','Active','User account is active'),
(2,'pending','Pending','User registration pending verification'),
(3,'suspended','Suspended','User account suspended'),
(4,'deleted','Deleted','User account deleted (soft)')
ON DUPLICATE KEY UPDATE label=VALUES(label), description=VALUES(description);
