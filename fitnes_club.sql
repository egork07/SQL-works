drop table if exists Payment;
drop table if exists Attendance;
drop table if exists TrainingSession;
drop table if exists ProgramEnrollment;
drop table if exists ProgramFit;
drop table if exists TrainerQualification;
drop table if exists Trainer;
drop table if exists MembershipDetails;
drop table if exists Members;

create table if not exists Members (
    member_id int primary key,
    full_name varchar(100),
    phone varchar(20),
    join_date date
);

create table if not exists MembershipDetails (
    membership_id int primary key,
    member_id int references Members(member_id),
    membership_type varchar(20),
    start_date date,
    end_date date
);

create table if not exists Trainer (
    trainer_id int primary key,
    full_name varchar(100),
    experience_years int
);

create table if not exists TrainerQualification (
    qualification_id int primary key,
    trainer_id int references Trainer(trainer_id),
    qualification_name varchar(100),
    issued_year int
);

create table if not exists ProgramFit (
    program_id int primary key,
    program_name varchar(100),
    schedule varchar(100),
    type_of_program varchar(20),
    difficulty_level varchar(20)
);

create table if not exists ProgramEnrollment (
    member_id int references Members(member_id),
    program_id int references ProgramFit(program_id),
    enrollment_date date,
    primary key (member_id, program_id)
);

create table if not exists TrainingSession (
    session_id int primary key,
    program_id int references ProgramFit(program_id),
    trainer_id int references Trainer(trainer_id),
    session_date date,
    duration_minutes int
);

create table if not exists Attendance (
    attendance_id int primary key,
    session_id int references TrainingSession(session_id),
    member_id int references Members(member_id),
    status varchar(20)
);

create table if not exists Payment (
    payment_id int primary key,
    member_id int references Members(member_id),
    payment_date date,
    amount decimal(10,2),
    payment_method varchar(20)
);
