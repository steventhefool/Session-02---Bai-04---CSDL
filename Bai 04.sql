create database userDB;
use userDB;

-- Cách 1 để giải quyết thì sẽ copy các số đó sang một cột khác với kiểu dữ liệu varchar/char rồi thêm số 0 vào đầu
-- Cách 2 là dùng alter table thay đổi kiểu dữ liệu của phone từ int sang varchar(10)

create table Users (
	UserID int auto_increment primary key,
    fullName varchar(100) not null,
    phoneNumber int not null
);
ALTER TABLE USERS
ADD New_PhoneNumber VARCHAR(15);
UPDATE USERS
SET New_PhoneNumber = LPAD(phoneNumber,10,'0');
ALTER TABLE USERS DROP COLUMN phoneNumber;
ALTER TABLE USERS CHANGE New_phoneNumber Phone VARCHAR(15);
