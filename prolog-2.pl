% --- Facts ---

% subject(SubjectCode, SubjectName)
subject(cse101, 'Introduction to Programming').
subject(cse102, 'Data Structures').
subject(mat101, 'Mathematics I').
subject(phy101, 'Physics I').

% teacher(TeacherName, SubjectCode)
teacher('Dr. Smith', cse101).
teacher('Prof. Johnson', cse102).
teacher('Dr. Lee', mat101).
teacher('Dr. Brown', phy101).

% student(StudentName, SubjectCode)
student('Alice', cse101).
student('Alice', mat101).
student('Bob', cse102).
student('Charlie', phy101).
student('Diana', cse101).
student('Diana', cse102).

% --- Rules ---

% Find which teacher teaches a student
teaches_teacher_to_student(Teacher, Student) :-
    teacher(Teacher, SubjectCode),
    student(Student, SubjectCode).

% Find all subjects a student takes
subjects_of_student(Student, SubjectName) :-
    student(Student, SubjectCode),
    subject(SubjectCode, SubjectName).

% Find all students under a teacher
students_of_teacher(Teacher, Student) :-
    teacher(Teacher, SubjectCode),
    student(Student, SubjectCode).

% Find teacher of a subject by name
teacher_of_subject(SubjectName, Teacher) :-
    subject(SubjectCode, SubjectName),
    teacher(Teacher, SubjectCode).
