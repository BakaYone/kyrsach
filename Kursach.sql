create database FinLab
use FinLab
go

create table Users
(
	Id int identity(1,1) primary key,
	FirstName nvarchar(20) not null check(len(FirstName) > 0),
	LastName nvarchar(20) not null check(len(LastName) > 0),
	Email nvarchar(50) not null unique check(Email like '%@%.%'),
	PhoneNumber nvarchar(12) not null unique check(PhoneNumber like '+7[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
	CreatedAt date not null default Getdate()
)

create table TransactionTypes
(
	Id int identity(1,1) primary key,
	Title nvarchar(20) not null unique
)

create table Transactions
(
	Id bigint identity(1,1) primary key,
	UserId int references Users(Id) on delete cascade not null,
	TypeId int references TransactionTypes(Id) on update cascade on delete no action not null,
	Cost money not null default 0,
	Description nvarchar(500) not null default ''
)