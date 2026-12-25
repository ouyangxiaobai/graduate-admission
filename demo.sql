SET NAMES utf8mb4;
INSERT INTO t_department VALUES (1,'示例工学院'),(2,'示例理学院');
INSERT INTO t_major VALUES
('001','M001',1,'软件工程','模拟专业','3',3,2),
('002','M002',1,'数据工程','模拟专业','3',2,2),
('003','M003',2,'应用数学','模拟专业','3',3,1);
INSERT INTO t_log(log_content,log_time,status) VALUES ('演示快照：模拟数据已载入，未执行真实录取','2024-05-01 09:00:00',7);
INSERT INTO t_student(candidate,student_name,total_grade,will1,will2,will3,will4,will5,will6,adjust,`rank`,province,city,subject_type,accepted_major_id,accepted_type) VALUES
('DEMO01','样本01',581,'001','002','003',NULL,NULL,NULL,1,1,'示例省','示例市','理工','001',1),
('DEMO02','样本02',557,'002','001','003',NULL,NULL,NULL,1,2,'示例省','示例市','理工','002',1),
('DEMO03','样本03',553,'003','001','002',NULL,NULL,NULL,1,3,'示例省','示例市','理工','003',1),
('DEMO04','样本04',526,'001','002','003',NULL,NULL,NULL,1,4,'示例省','示例市','理工','001',1),
('DEMO05','样本05',504,'002','001','003',NULL,NULL,NULL,1,5,'示例省','示例市','理工','002',1),
('DEMO06','样本06',499,'002','001','003',NULL,NULL,NULL,1,6,'示例省','示例市','理工',NULL,0),
('DEMO07','样本07',486,'002','001','003',NULL,NULL,NULL,1,7,'示例省','示例市','理工',NULL,0),
('DEMO08','样本08',463,'002','001','003',NULL,NULL,NULL,0,8,'示例省','示例市','理工',NULL,-1);
