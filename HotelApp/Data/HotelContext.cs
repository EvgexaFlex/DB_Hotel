using HotelApp.Models;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;

namespace HotelApp.Data
{
    public class HotelContext : DbContext
    {
        public DbSet<Hotel> Hotels { get; set; }
        public DbSet<Room> Rooms { get; set; }
        public DbSet<Client> Clients { get; set; }
        public DbSet<Stay> Stays { get; set; }
        public DbSet<Position> Positions { get; set; }
        public DbSet<Staff> Staff { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseNpgsql("Host=192.168.56.101;Database=hotel_db;Username=postgres;Password=postgres");
        }
    }
}