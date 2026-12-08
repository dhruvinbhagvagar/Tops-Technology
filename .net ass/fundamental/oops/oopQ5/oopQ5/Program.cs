
using System;

class AppUser
{
    public string Name = "";

    public void Greet()
    {
        Console.WriteLine("Welcome, " + Name + "!");
    }
}

class Program
{
    static void Main()
    {
        AppUser user = new AppUser();

        user.Name = "Zomato User";

        user.Greet();
    }
}
