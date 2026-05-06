import '../../models/weekly_menu_model.dart';

final defaultWeeklyMenuDays = [
  WeeklyMenuDayModel(dayName: 'Monday', isEnabled: true, lunchMenu: 'Roti, Dal, Paneer, Rice', dinnerMenu: 'Roti, Sabji, Dal, Rice'),
  WeeklyMenuDayModel(dayName: 'Tuesday', isEnabled: true, lunchMenu: 'Puri, Aloo Sabji, Shrikhand', dinnerMenu: 'Khichdi, Kadhi, Rotlo'),
  WeeklyMenuDayModel(dayName: 'Wednesday', isEnabled: true, lunchMenu: 'Roti, Mixed Veg, Dal, Rice', dinnerMenu: 'Paratha, Baingan Bharta, Dal'),
  WeeklyMenuDayModel(dayName: 'Thursday', isEnabled: true, lunchMenu: 'Roti, Sev Tameta, Dal, Rice', dinnerMenu: 'Roti, Sabji, Dal, Rice'),
  WeeklyMenuDayModel(dayName: 'Friday', isEnabled: true, lunchMenu: 'Roti, Chana Masala, Dal, Rice', dinnerMenu: 'Pulao, Raita, Papad'),
  WeeklyMenuDayModel(dayName: 'Saturday', isEnabled: true, lunchMenu: 'Roti, Bhindi Masala, Dal, Rice', dinnerMenu: 'Roti, Sabji, Dal, Rice'),
  WeeklyMenuDayModel(dayName: 'Sunday', isEnabled: false, lunchMenu: '', dinnerMenu: ''),
];

final mockWeeklyMenu = WeeklyMenuModel(
  id: 'wm-001',
  providerId: 'provider_001',
  weekTitle: 'This Week\'s Subscription Menu',
  days: List.from(defaultWeeklyMenuDays),
  createdAt: DateTime.now().subtract(const Duration(days: 7)),
  updatedAt: DateTime.now(),
);
