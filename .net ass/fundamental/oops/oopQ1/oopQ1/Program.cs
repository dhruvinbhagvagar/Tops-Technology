
using System;
using System.Collections.Generic;

class Playlist
{
    public string Name = "";
    public List<string> Songs = new List<string>();
}

class Program
{
    static void Main()
    {
        Playlist p = new Playlist();

        p.Name = "My Playlist";

        p.Songs.Add("blinding lights");
        p.Songs.Add("only You");
        p.Songs.Add("the hills");

        Console.WriteLine("Playlist Name: " + p.Name);

        foreach (string song in p.Songs)
        {
            Console.WriteLine(song);
        }
    }
}
