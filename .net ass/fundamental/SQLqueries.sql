--first question
Create table FoodMenu(FoodID int primary key,FoodName varchar(50),Price int);

insert into FoodMenu values(1, 'Pizza', 250),(2, 'Burger', 150),(3, 'Paneer', 300),(4, 'Sandwich', 120);

select FoodName, Price
from FoodMenu
where Price > 200;

--second question 
create table Playlist(SongID int identity(1,1) primary key,SongName varchar(50),Artist varchar(50),Duration varchar(10));
insert into Playlist (SongName, Artist, Duration)values('Perfect', 'Ed Sheeran', '4:12'),('baby', 'justin', '3:44'),('blinding lights', 'weekend', '4:24');

select * from Playlist;

--third question
create table Users(UserID int primary key,Username varchar(50),Phoneno varchar(15));
select * from Users;
insert into Users values(1, 'cricketfan', '989878784545'),(2, 'abhi', '9874653211'),(3, 'rohan', '1234567899');

update Users 
set Phoneno = '7777777777'
WHERE Username = 'cricketfan';

select * from Users;

--fourth question
create table Cart(CartID int primary key,ItemName varchar(50),Quantity int);

insert into Cart values(1, 'Mobile', 3),(2, 'Laptop', 0),(3, 'mouse', 2),(4, 'speaker', 0);
SELECT * FROM Cart;

delete from Cart
where Quantity = 0;
select * from  Cart;

--fifth question

create table  Orders(OrderID int primary key,CustomerName varchar(50),PaymentMethod varchar(20));
insert into  Orders values(1, 'Rohan', 'cash'),(2, 'Raju', 'card'),(3, 'slock', 'upi'),(4, 'Jay', 'upi'),(5, 'jesal', 'cash'),(6, 'shyon', 'card'),(7, 'jash', 'upi');
select * from Orders

select PaymentMethod, count(*) as TotalOrders
from Orders
group by PaymentMethod;





