-- Seed data for department, state, rank, and staff tables
BEGIN TRANSACTION;

-- departments
INSERT INTO department (department_name) VALUES
('Human Resources'),
('Engineering'),
('Sales'),
('Marketing'),
('Finance');

-- states (3-char codes)
INSERT INTO state (state_name) VALUES
('Johor'),
('Kedah'),
('Kelantan'),
('Melaka'),
('Negeri Sembilan'),
('Pahang'),
('Perak'),
('Perlis'),
('Penang'),
('Selangor'),
('Terengganu'),
('Sabah'),
('Sarawak'),
('Kuala Lumpur'),
('Putrajaya'),
('Labuan');

-- ranks
INSERT INTO rank (rank_name) VALUES
('Intern'),
('Junior'),
('Mid'),
('Senior'),
('Manager'),
('Director');

-- staff
INSERT INTO staff (staff_name, staff_icno, staff_phone, staff_dob, department_id, state_id, rank_id) VALUES
('Ahmad Abdullah','900101011234','0123456789','1990-01-01',1,1,3),
('Siti Nur','920202022345','0132345678','1992-02-02',1,10,2),
('Lim Hock','910303033456','0143456789','1991-03-03',2,9,4),
('Tan Wei','930404044567','0154567890','1993-04-04',2,3,3),
('Ong Lee','940505055678','0165678901','1994-05-05',3,14,2),
('Devi Kumar','950606066789','0176789012','1995-06-06',4,2,3),
('Raj Singh','960707077890','0187890123','1996-07-07',3,4,4),
('Nurul Aina','970808088901','0198901234','1997-08-08',4,11,2),
('Amir Hassan','980909099012','0209012345','1998-09-09',5,6,5),
('Aishah Binti','990101100123','0210123456','1999-01-01',1,12,1),
('Farid Ismail','000202112345','0222345678','2000-02-02',2,13,3),
('Haziq Rahman','010303123456','0233456789','2001-03-03',3,7,2),
('Mei Ling','020404014567','0244567890','2002-04-04',2,9,1),
('Chong Ming','030505025678','0255678901','2003-05-05',4,10,4),
('Lina Rosli','040606036789','0266789012','2004-06-06',5,15,6);

INSERT INTO [user] (username, password) VALUES
('admin123', '123admin123');

COMMIT;

