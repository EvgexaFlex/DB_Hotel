using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace HotelApp.Models
{
    [Table("hotels")]
    public class Hotel
    {
        [Key, Column("id")] public int Id { get; set; }
        [Column("name")] public string Name { get; set; }
        [Column("inn")] public string Inn { get; set; }
        [Column("director")] public string Director { get; set; }
        [Column("owner")] public string Owner { get; set; }
        [Column("address")] public string Address { get; set; }
        [Column("total_rooms_count")] public int TotalRoomsCount { get; set; }

        public virtual ICollection<Room> Rooms { get; set; } = new List<Room>();
    }

    [Table("rooms")]
    public class Room
    {
        [Key, Column("id")] public int Id { get; set; }
        [Column("hotel_id")] public int HotelId { get; set; }
        [Column("room_number")] public string RoomNumber { get; set; }
        [Column("price_per_day")] public decimal Price { get; set; }
        [Column("status")] public string Status { get; set; } 
        [Column("capacity")] public int Capacity { get; set; }

        [ForeignKey("HotelId")] public virtual Hotel Hotel { get; set; }
        public virtual ICollection<Stay> Stays { get; set; }
    }

    [Table("clients")]
    public class Client
    {
        [Key, Column("id")] public int Id { get; set; }
        [Column("full_name")] public string FullName { get; set; }
        [Column("passport_data")] public string Passport { get; set; }
        [Column("phone")] public string Phone { get; set; }
    }

    [Table("stays")]
    public class Stay
    {
        [Key, Column("id")] public int Id { get; set; }
        [Column("room_id")] public int RoomId { get; set; }
        [Column("client_id")] public int ClientId { get; set; }
        [Column("check_in_date")] public DateTime CheckIn { get; set; }
        [Column("check_out_date")] public DateTime? CheckOut { get; set; }
        [Column("deposit")] public decimal Deposit { get; set; }

        [ForeignKey("RoomId")] public virtual Room Room { get; set; }
        [ForeignKey("ClientId")] public virtual Client Client { get; set; }
    }

    [Table("positions")]
    public class Position
    {
        [Key, Column("id")] public int Id { get; set; }
        [Column("name")] public string Name { get; set; }
        [Column("salary_base")] public decimal SalaryBase { get; set; }

        public virtual ICollection<Staff> StaffMembers { get; set; }
    }

    [Table("staff")]
    public class Staff
    {
        [Key, Column("id")] public int Id { get; set; }

        [Column("hotel_id")] public int HotelId { get; set; }

        [Column("inn")] public string Inn { get; set; }

        [Column("full_name")] public string FullName { get; set; }

        [Column("position_id")] public int? PositionId { get; set; }

        [Column("hire_date")] public DateTime HireDate { get; set; } = DateTime.Now;

        [ForeignKey("HotelId")] public virtual Hotel Hotel { get; set; }
        [ForeignKey("PositionId")] public virtual Position Position { get; set; }
    }
}