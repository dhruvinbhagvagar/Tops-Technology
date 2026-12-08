
using System;

class FoodOrder
{
    public int OrderId;
    public string RestaurantName = "";
    public double Amount;

    public void ApplyDiscount(double percent)
    {
        Amount = Amount - (Amount * percent / 100);
    }
}

class Program2
{
    static void Main()
    {
        FoodOrder f = new FoodOrder();

        f.OrderId = 101;
        f.RestaurantName = "Pizza Hut";
        f.Amount = 1000;

        f.ApplyDiscount(10);

        Console.WriteLine("Order ID: " + f.OrderId);
        Console.WriteLine("Restaurant: " + f.RestaurantName);
        Console.WriteLine("Final Amount: " + f.Amount);
    }
}
