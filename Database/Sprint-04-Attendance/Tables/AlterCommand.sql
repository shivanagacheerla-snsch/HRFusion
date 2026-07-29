ALTER TABLE attendance.Attendance
ADD AttendanceSource VARCHAR(20) NOT NULL
    CONSTRAINT DF_Attendance_AttendanceSource
    DEFAULT ('BIOMETRIC');
GO