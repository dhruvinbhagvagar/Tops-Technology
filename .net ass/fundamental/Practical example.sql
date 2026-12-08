create table Restaurantss(Restaurantid int primary key,Name varchar(50) unique,Cuisine varchar(30),Rating decimal(2,1));
select * from Restaurantss;

insert into Restaurantss(Restaurantid, Name, Cuisine, Rating)values(1, 'pizza hut', 'Indian', 4.9),(2, 'Macd', 'Ita', 4.0),(3, 'nuddles set', 'Chinese', 3.3);

select * from Restaurantss;

--second que
update Restaurantss
set Rating = 4.8
where Name = 'pizza hut';

select * from Restaurantss;

--third que

create table FoodOrderss(Orderid int primary key,Restaurantid int,Itemname varchar(50),Price int,foreign key (Restaurantid)references Restaurantss(Restaurantid));

insert into FoodOrderss(Orderid, Restaurantid, Itemname, Price)values(101, 1, 'pizza', 700),(102, 2, 'burger', 150);

select * from FoodOrderss;

--fourth que
select
    FoodOrderss.Orderid,
    Restaurantss.Name,
    FoodOrderss.Itemname,
    FoodOrderss.Price
from FoodOrderss
inner join Restaurantss
on FoodOrderss.Restaurantid = Restaurantss.Restaurantid;

--fifth que
create view TopRatedRestaurantss as
select * from Restaurantss
where Rating >= 4.5;
select * from TopRatedRestaurantss;