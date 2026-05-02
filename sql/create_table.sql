CREATE TABLE department (
	 department_id INT IDENTITY(1,1) PRIMARY KEY,
	 department_name VARCHAR(100) NOT NULL
);

CREATE TABLE state (
    state_id INT IDENTITY(1,1) PRIMARY KEY,
    state_name VARCHAR(100) NOT NULL
);

CREATE TABLE [rank] (
     rank_id INT IDENTITY(1,1) PRIMARY KEY,
     rank_name VARCHAR(100) NOT NULL
);

CREATE TABLE staff(
    staff_id INT IDENTITY(1,1) PRIMARY KEY,
    staff_icno VARCHAR(20) NOT NULL,
    staff_dob DATE NOT NULL,
    staff_phone VARCHAR(20) NOT NULL,
    staff_name VARCHAR(50) NOT NULL,
    department_id INT NOT NULL,
    state_id INT NOT NULL,
    rank_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (state_id) REFERENCES state(state_id),
    FOREIGN KEY (rank_id) REFERENCES rank(rank_id)
);

CREATE TABLE [user](
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL
);
