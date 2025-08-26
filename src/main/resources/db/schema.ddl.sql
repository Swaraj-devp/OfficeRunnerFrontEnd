CREATE SCHEMA `office-runner` ;
USE `office-runner`;
CREATE TABLE `batch` (
  `id` int NOT NULL AUTO_INCREMENT,
  `duration` varchar(45) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `subject` varchar(128) DEFAULT NULL,
  `status` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`)
);



CREATE TABLE `course` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `subjects` varchar(128) DEFAULT NULL,
  `fees` int DEFAULT NULL,
  `teacher` varchar(64) DEFAULT NULL,
  `duration` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `contact` varchar(16) DEFAULT NULL,
  `email` varchar(32) DEFAULT NULL,
  `address` varchar(64) DEFAULT NULL,
  `gender` varchar(8) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `qualification` varchar(32) DEFAULT NULL,
  `batch` varchar(32) DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `fees` float NOT NULL,
  `paid_fees` float NOT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `pending_fees` float NOT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`)
);

CREATE TABLE `exam` (
  `exam_id` bigint NOT NULL AUTO_INCREMENT,
  `exam_name` varchar(256) NOT NULL,
  `subject` varchar(256) NOT NULL,
  PRIMARY KEY (`exam_id`)
);

CREATE TABLE `login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);




CREATE TABLE `question` (
  `question_id` bigint NOT NULL AUTO_INCREMENT,
  `question` varchar(512) DEFAULT NULL,
  `option_a` varchar(256) DEFAULT NULL,
  `option_b` varchar(256) DEFAULT NULL,
  `option_c` varchar(256) DEFAULT NULL,
  `option_d` varchar(256) DEFAULT NULL,
  `answer` varchar(256) DEFAULT NULL,
  `exam_id` bigint DEFAULT NULL,
  PRIMARY KEY (`question_id`),
  KEY `exam_id` (`exam_id`),
  CONSTRAINT `question_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `exam` (`exam_id`)
);




CREATE TABLE `payment_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` float NOT NULL,
  `payment_date` date DEFAULT NULL,
  `student` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKhpnv7f6e9lxebisvm6pl7f4r5` (`student`),
  CONSTRAINT `FKhpnv7f6e9lxebisvm6pl7f4r5` FOREIGN KEY (`student`) REFERENCES `student` (`id`)
);
CREATE TABLE `student_batch` (
  `student_id` int NOT NULL,
  `batch_id` int NOT NULL,
  KEY `FKjgvqokqqeasyvrtn72pi7mccq` (`batch_id`),
  KEY `FKbjruv8yynvd2vlhoorc5knmfv` (`student_id`),
  CONSTRAINT `FKbjruv8yynvd2vlhoorc5knmfv` FOREIGN KEY (`student_id`) REFERENCES `student` (`id`),
  CONSTRAINT `FKjgvqokqqeasyvrtn72pi7mccq` FOREIGN KEY (`batch_id`) REFERENCES `batch` (`id`)
);


CREATE TABLE `student_course` (
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  KEY `FKejrkh4gv8iqgmspsanaji90ws` (`course_id`),
  KEY `FKq7yw2wg9wlt2cnj480hcdn6dq` (`student_id`),
  CONSTRAINT `FKejrkh4gv8iqgmspsanaji90ws` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`),
  CONSTRAINT `FKq7yw2wg9wlt2cnj480hcdn6dq` FOREIGN KEY (`student_id`) REFERENCES `student` (`id`)
);


CREATE TABLE `student_exam_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `exam_id` bigint DEFAULT NULL,
  `marks` int DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `subject` (
  `id` int NOT NULL AUTO_INCREMENT,
  `duration` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
);


CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    batch_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(10) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES student(id),
    FOREIGN KEY (batch_id) REFERENCES batch(id)
);
CREATE TABLE `teacher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(64) DEFAULT NULL,
  `contact` varchar(16) DEFAULT NULL,
  `email` varchar(32) DEFAULT NULL,
  `gender` varchar(8) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `batch_subject` (
  `batch_id` int NOT NULL,
  `subject_id` int NOT NULL,
  KEY `FKc50f23rse70whwvqvl9lo7b91` (`subject_id`),
  KEY `FK9ljyj7fyx4ontiu06cxykmot` (`batch_id`),
  CONSTRAINT `FK9ljyj7fyx4ontiu06cxykmot` FOREIGN KEY (`batch_id`) REFERENCES `batch` (`id`),
  CONSTRAINT `FKc50f23rse70whwvqvl9lo7b91` FOREIGN KEY (`subject_id`) REFERENCES `subject` (`id`)
);

CREATE TABLE `course_subject` (
  `course_id` int NOT NULL,
  `subject_id` int NOT NULL,
  KEY `FKrgvi27jaunywtmox1h4dpl0d0` (`subject_id`),
  KEY `FK3aybh24ba5rqjcu3c9cuo40e4` (`course_id`),
  CONSTRAINT `FK3aybh24ba5rqjcu3c9cuo40e4` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`),
  CONSTRAINT `FKrgvi27jaunywtmox1h4dpl0d0` FOREIGN KEY (`subject_id`) REFERENCES `subject` (`id`)
);


CREATE TABLE `assignment_topics` (
  id int NOT NULL AUTO_INCREMENT,
  topic varchar(255) NOT NULL,
  batch_id int DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKgwe114wqbon2grejwqyci5blv (batch_id),
  CONSTRAINT FKgwe114wqbon2grejwqyci5blv FOREIGN KEY (batch_id) REFERENCES batch (id)
);
