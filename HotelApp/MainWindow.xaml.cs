using System;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using Microsoft.EntityFrameworkCore;
using HotelApp.Data;
using HotelApp.Models;
using System.Collections.Generic;

namespace HotelApp
{
    public partial class MainWindow : Window
    {
        private HotelContext _context = new HotelContext();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void Window_Loaded(object sender, RoutedEventArgs e)
        {
            _context.Hotels.Load();
            GridHotels.ItemsSource = _context.Hotels.Local.ToObservableCollection();

            _context.Clients.Load();
            GridClients.ItemsSource = _context.Clients.Local.ToObservableCollection();
            
            _context.Positions.Load();
            GridPositions.ItemsSource = _context.Positions.Local.ToObservableCollection();
            
            _context.Staff.Load();
            GridStaff.ItemsSource = _context.Staff.Local.ToObservableCollection();
            
            ColStaffHotel.ItemsSource = _context.Hotels.Local.ToObservableCollection();
            ColStaffPosition.ItemsSource = _context.Positions.Local.ToObservableCollection();
        }

        // --- ЛОГИКА (1:M) ---

        private void GridHotels_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (GridHotels.SelectedItem is Hotel selectedHotel)
            {
                _context.Entry(selectedHotel).Collection(h => h.Rooms).Load();
                GridRooms.ItemsSource = selectedHotel.Rooms;
            }
            else
            {
                GridRooms.ItemsSource = null;
            }
        }

        // --- CRUD ОПЕРАЦИИ ---

        private void BtnAddHotel_Click(object sender, RoutedEventArgs e)
        {
            _context.Hotels.Local.Add(new Hotel { Name = "Новый отель", Address = "Адрес" });
            GridHotels.Items.Refresh();
        }

        private void BtnDeleteHotel_Click(object sender, RoutedEventArgs e)
        {
            if (GridHotels.SelectedItem is Hotel hotel)
            {
                _context.Hotels.Remove(hotel);
            }
        }

        private void BtnAddRoom_Click(object sender, RoutedEventArgs e)
        {
            if (GridHotels.SelectedItem is Hotel selectedHotel)
            {
                selectedHotel.Rooms.Add(new Room { RoomNumber = "101", Price = 1000, Status = "Active" });
                GridRooms.Items.Refresh();
            }
            else
            {
                MessageBox.Show("Выберите отель!");
            }
        }

        private void BtnDeleteRoom_Click(object sender, RoutedEventArgs e)
        {
            if (GridRooms.SelectedItem is Room room)
            {
                _context.Rooms.Remove(room);
            }
        }

        private void BtnSave_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                _context.SaveChanges();
                MessageBox.Show("Данные сохранены!");
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}");
            }
        }

        private void BtnSaveClients_Click(object sender, RoutedEventArgs e)
        {
            _context.SaveChanges();
            MessageBox.Show("Клиенты сохранены!");
        }


        private void FilterHotel_Changed(object sender, TextChangedEventArgs e)
        {
            ApplyHotelFilters();
        }

        private void ApplyHotelFilters()
        {
            var query = _context.Hotels.Local.AsEnumerable();


            if (!string.IsNullOrWhiteSpace(FilterName.Text))
            {
                query = query.Where(h => h.Name != null &&
                                         h.Name.Contains(FilterName.Text, StringComparison.OrdinalIgnoreCase));
            }

            if (!string.IsNullOrWhiteSpace(FilterInn.Text))
            {
                query = query.Where(h => h.Inn != null &&
                                         h.Inn.Contains(FilterInn.Text));
            }

            if (!string.IsNullOrWhiteSpace(FilterDirector.Text))
            {
                query = query.Where(h => h.Director != null &&
                                         h.Director.Contains(FilterDirector.Text, StringComparison.OrdinalIgnoreCase));
            }

            if (!string.IsNullOrWhiteSpace(FilterOwner.Text))
            {
                query = query.Where(h => h.Owner != null &&
                                         h.Owner.Contains(FilterOwner.Text, StringComparison.OrdinalIgnoreCase));
            }

            GridHotels.ItemsSource = query.ToList();
        }

        private void BtnClearFilters_Click(object sender, RoutedEventArgs e)
        {
            FilterName.Text = "";
            FilterInn.Text = "";
            FilterDirector.Text = "";
            FilterOwner.Text = "";
        }


        private void FilterClient_Changed(object sender, TextChangedEventArgs e)
        {
            var query = _context.Clients.Local.AsEnumerable();

            if (!string.IsNullOrWhiteSpace(FilterClientName.Text))
                query = query.Where(c => c.FullName != null && c.FullName.Contains(FilterClientName.Text, StringComparison.OrdinalIgnoreCase));

            if (!string.IsNullOrWhiteSpace(FilterClientPassport.Text))
                query = query.Where(c => c.Passport != null && c.Passport.Contains(FilterClientPassport.Text));

            if (!string.IsNullOrWhiteSpace(FilterClientPhone.Text))
                query = query.Where(c => c.Phone != null && c.Phone.Contains(FilterClientPhone.Text));

            GridClients.ItemsSource = query.ToList();
        }

        private void BtnRefresh_Click(object sender, RoutedEventArgs e)
        {
            var result = MessageBox.Show("Все несохраненные изменения будут потеряны. Обновить?",
                                         "Обновление",
                                         MessageBoxButton.YesNo,
                                         MessageBoxImage.Warning);

            if (result == MessageBoxResult.Yes)
            {
                try
                {
                    _context.ChangeTracker.Clear();

                    _context.Hotels.Load();
                    _context.Clients.Load();
                    _context.Positions.Load(); 
                    _context.Staff.Load();
                    GridHotels.ItemsSource = _context.Hotels.Local.ToObservableCollection();
                    GridClients.ItemsSource = _context.Clients.Local.ToObservableCollection();
                    GridPositions.ItemsSource = _context.Positions.Local.ToObservableCollection(); // +
                    GridStaff.ItemsSource = _context.Staff.Local.ToObservableCollection();         // +
                    GridRooms.ItemsSource = null;
                    ColStaffHotel.ItemsSource = _context.Hotels.Local.ToObservableCollection();
                    ColStaffPosition.ItemsSource = _context.Positions.Local.ToObservableCollection();

                    MessageBox.Show("Данные обновлены из базы.");
                }
                catch (Exception ex)
                {
                    MessageBox.Show($"Ошибка при обновлении: {ex.Message}");
                }
            }
        }
        private void BtnSavePositions_Click(object sender, RoutedEventArgs e)
        {
            try { _context.SaveChanges(); MessageBox.Show("Должности сохранены!"); }
            catch (Exception ex) { MessageBox.Show("Ошибка: " + ex.Message); }
        }

        private void BtnDeletePosition_Click(object sender, RoutedEventArgs e)
        {
            if (GridPositions.SelectedItem is Position p) _context.Positions.Remove(p);
        }

        private void FilterPosition_Changed(object sender, TextChangedEventArgs e)
        {
            var filter = FilterPositionName.Text;
            GridPositions.ItemsSource = _context.Positions.Local
                .Where(p => p.Name != null && p.Name.Contains(filter, StringComparison.OrdinalIgnoreCase))
                .ToList();
        }


        private void BtnSaveStaff_Click(object sender, RoutedEventArgs e)
        {
            try { _context.SaveChanges(); MessageBox.Show("Персонал сохранен!"); }
            catch (Exception ex) { MessageBox.Show("Ошибка: " + ex.Message); }
        }

        private void BtnDeleteStaff_Click(object sender, RoutedEventArgs e)
        {
            if (GridStaff.SelectedItem is Staff s) _context.Staff.Remove(s);
        }

        private void FilterStaff_Changed(object sender, TextChangedEventArgs e)
        {
            var query = _context.Staff.Local.AsEnumerable();

            if (!string.IsNullOrWhiteSpace(FilterStaffName.Text))
                query = query.Where(s => s.FullName != null && s.FullName.Contains(FilterStaffName.Text, StringComparison.OrdinalIgnoreCase));

            if (!string.IsNullOrWhiteSpace(FilterStaffInn.Text))
                query = query.Where(s => s.Inn != null && s.Inn.Contains(FilterStaffInn.Text));

            GridStaff.ItemsSource = query.ToList();
        }
        // --- ОТЧЕТЫ ---

        // Отчет 1: Перечень свободных номеров на дату
        private void BtnReportFree_Click(object sender, RoutedEventArgs e)
        {
            DateTime date = (DpReportDate.SelectedDate ?? DateTime.Now).ToUniversalTime();

            var occupiedRoomIds = _context.Stays
                .Where(s => s.CheckIn <= date && (s.CheckOut == null || s.CheckOut > date))
                .Select(s => s.RoomId);

            var freeRooms = _context.Rooms
                .Where(r => !occupiedRoomIds.Contains(r.Id) && r.Status == "Active")
                .Select(r => new
                {
                    Отель = r.Hotel.Name,
                    Номер = r.RoomNumber,
                    Цена = r.Price,
                    Мест = r.Capacity
                })
                .OrderBy(x => x.Отель).ThenBy(x => x.Цена) 
                .ToList();

            GridReports.ItemsSource = freeRooms;
        }

        // Отчет 2: Статистика (Свободно/Занято)
        private void BtnReportStats_Click(object sender, RoutedEventArgs e)
        {
            DateTime date = (DpReportDate.SelectedDate ?? DateTime.Now).ToUniversalTime();

            var stats = _context.Rooms
                .GroupBy(r => r.Hotel.Name)
                .Select(g => new
                {
                    Отель = g.Key,
                    Всего_номеров = g.Count(),
                    Занято = g.Count(r => r.Stays.Any(s => s.CheckIn <= date && (s.CheckOut == null || s.CheckOut > date))),
                    Свободно = g.Count(r => !r.Stays.Any(s => s.CheckIn <= date && (s.CheckOut == null || s.CheckOut > date)))
                })
                .ToList();

            GridReports.ItemsSource = stats;
        }

        // Отчет 3: Посетители за период (формируется из 2+ таблиц: Clients, Stays, Rooms)
        private void BtnReportVisitors_Click(object sender, RoutedEventArgs e)
        {
            DateTime dStart = (DpStart.SelectedDate ?? DateTime.Now.AddMonths(-1)).ToUniversalTime();
            DateTime dEnd = (DpEnd.SelectedDate ?? DateTime.Now).ToUniversalTime();

            var report = _context.Stays
                .Include(s => s.Client)
                .Include(s => s.Room)
                .ThenInclude(r => r.Hotel)
                .Where(s => s.CheckIn >= dStart && s.CheckIn <= dEnd)
                .Select(s => new
                {
                    ФИО_Клиента = s.Client.FullName,
                    Телефон = s.Client.Phone,
                    Отель = s.Room.Hotel.Name,
                    Номер = s.Room.RoomNumber,
                    Дата_Заезда = s.CheckIn,
                    Дата_Выезда = s.CheckOut,
                    Сумма_залога = s.Deposit
                })
                .OrderBy(x => x.Дата_Заезда) 
                .ToList();

            GridReports.ItemsSource = report;
        }
    }
}