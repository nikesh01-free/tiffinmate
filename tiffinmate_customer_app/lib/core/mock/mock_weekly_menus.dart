import '../../models/weekly_menu_model.dart';

class MockWeeklyMenus {
  static final List<WeeklyMenuModel> weeklyMenus = [
    // Provider 1: Veg weekly menu
    WeeklyMenuModel(
      id: 'wm_1',
      providerId: '1',
      weekTitle: 'Healthy Homestyle Gujarati & Punjabi (Veg)',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      days: [
        WeeklyMenuDayModel(
          dayName: 'Monday',
          lunchMenu: 'Sev Tamatar, Roti, Jeera Rice, Dal Fry, Chhas, Salad',
          dinnerMenu: 'Aloo Gobi Matar, Phulka Roti, Moong Dal, Khichdi, Papad',
          specialItem: 'Sweet Bundi',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Tuesday',
          lunchMenu: 'Paneer Butter Masala, Butter Naan, Veg Pulav, Kadhi, Pickle',
          dinnerMenu: 'Baingan Bharta, Bajra Rotla, Khichdi, Kadhi, Garlic Chutney',
          specialItem: 'Moong Dal Halwa',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Wednesday',
          lunchMenu: 'Chole Masala, Bhature, Steamed Rice, Boondi Raita, Onion Salad',
          dinnerMenu: 'Gatta Curry, Phulka Roti, Jeera Rice, Dal Fry, Papad',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Thursday',
          lunchMenu: 'Mix Veg Curry, Roti, Veg Biryani, Mix Veg Raita, Pickle',
          dinnerMenu: 'Bhindi Masala, Phulka Roti, Yellow Dal, Steamed Rice',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Friday',
          lunchMenu: 'Kadhai Paneer, Laccha Paratha, Peas Pulao, Dal Makhani',
          dinnerMenu: 'Lauki Kofta Curry, Roti, Moong Khichdi, Kadhi',
          specialItem: 'Gulab Jamun',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Saturday',
          lunchMenu: 'Gujarati Dal-Bati, Churma Ladoo, Garlic Chutney, Chhas',
          dinnerMenu: 'Sookhi Aloo Jeera, Puri, Dal Tadka, Steamed Rice',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Sunday',
          lunchMenu: '',
          dinnerMenu: '',
          isEnabled: false, // Sunday closed
        ),
      ],
    ),

    // Provider 2: Jain weekly menu
    WeeklyMenuModel(
      id: 'wm_2',
      providerId: '2',
      weekTitle: 'Satvik Pure Jain Meal Plan',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      days: [
        WeeklyMenuDayModel(
          dayName: 'Monday',
          lunchMenu: 'Gatta Masala (Jain), Phulka Roti, Steamed Rice, Gujarati Dal, Chhas',
          dinnerMenu: 'Sookhi Bhindi Masala, Paratha, Khichdi, Kadhi',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Tuesday',
          lunchMenu: 'Paneer Bhurji (No onion/garlic), Roti, Tomato Pulao, Kadhi',
          dinnerMenu: 'Kele Ki Sabji, Phulka Roti, Moong Dal, Steamed Rice',
          specialItem: 'Suji Ka Halwa',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Wednesday',
          lunchMenu: 'Chole Curry (Jain), Puri, Jeera Rice, Boondi Raita',
          dinnerMenu: 'Lauki Curry, Roti, Yellow Dal Tadka, Rice',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Thursday',
          lunchMenu: 'Kadhai Paneer (Jain), Paratha, Veg Pulao, Moong Dal Tadka',
          dinnerMenu: 'Sev Tamatar (No garlic), Phulka Roti, Khichdi, Kadhi',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Friday',
          lunchMenu: 'Rajma Curry, Steamed Rice, Chapati, Curd, Salad',
          dinnerMenu: 'Cabbage Sambhariya, Phulka Roti, Dal Fry, Jeera Rice',
          specialItem: 'Kheer',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Saturday',
          lunchMenu: 'Gujarati Kadhi, Khichdi, Aloo Gobi (Jain version, no potato - Raw Banana Fry), Roti',
          dinnerMenu: 'Methi Thepla, Sukhi Bhaji, Chhas',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Sunday',
          lunchMenu: '',
          dinnerMenu: '',
          isEnabled: false,
        ),
      ],
    ),

    // Provider 3: Non-veg weekly menu
    WeeklyMenuModel(
      id: 'wm_3',
      providerId: '3',
      weekTitle: 'Fusion Spice Meat & Veg Combo',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      days: [
        WeeklyMenuDayModel(
          dayName: 'Monday',
          lunchMenu: 'Chicken Curry, Rumali Roti, Chicken Biryani, Raita',
          dinnerMenu: 'Egg Bhurji, Phulka Roti, Dal Tadka, Steamed Rice',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Tuesday',
          lunchMenu: 'Kadhai Paneer, Butter Naan, Jeera Rice, Dal Fry',
          dinnerMenu: 'Aloo Jeera, Phulka Roti, Moong Dal Khichdi, Papad',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Wednesday',
          lunchMenu: 'Butter Chicken, Garlic Naan, Egg Pulao, Salad',
          dinnerMenu: 'Chicken Keema, Paratha, Steamed Rice, Dal Tadka',
          specialItem: 'Chocolate Brownie',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Thursday',
          lunchMenu: 'Fish Fry, Steamed Rice, Goan Fish Curry, Salad',
          dinnerMenu: 'Mix Veg, Phulka Roti, Yellow Dal, Rice',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Friday',
          lunchMenu: 'Mutton Rogan Josh, Tandoori Roti, Veg Biryani, Raita',
          dinnerMenu: 'Egg Curry, Phulka Roti, Steamed Rice, Papad',
          specialItem: 'Shahi Tukda',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Saturday',
          lunchMenu: 'Chicken Masala, Paratha, Peas Pulao, Dal Fry',
          dinnerMenu: 'Paneer Tikka, Phulka Roti, Khichdi, Kadhi',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Sunday',
          lunchMenu: 'Special Hyderabadi Chicken Biryani, Salan, Mirchi Ka Salan',
          dinnerMenu: 'Light Chicken Soup, Phulka, Steamed Rice, Moong Dal',
          specialItem: 'Double Ka Meetha',
          isEnabled: true,
        ),
      ],
    ),

    // Provider 4: Healthy diet weekly menu
    WeeklyMenuModel(
      id: 'wm_4',
      providerId: '4',
      weekTitle: 'Low-Calorie & High-Protein Diet Plan',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      days: [
        WeeklyMenuDayModel(
          dayName: 'Monday',
          lunchMenu: 'Boiled Paneer & Broccoli Salad, Oats Roti, Brown Rice, Dal Tadka',
          dinnerMenu: 'Grilled Chicken Breast, Quinoa, Mix Veg Stir Fry',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Tuesday',
          lunchMenu: 'Soya Chunks Masala, Jowar Bhakri, Brown Rice, Yellow Dal, Salad',
          dinnerMenu: 'Sautéed Paneer, Sautéed Mushrooms, Steamed Vegetables',
          specialItem: 'Fruit Salad with Honey',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Wednesday',
          lunchMenu: 'Boiled Egg & Chana Salad, Multigrain Roti, Brown Rice, Palak Dal',
          dinnerMenu: 'Baked Fish, Sweet Potato Mash, Asparagus Stir Fry',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Thursday',
          lunchMenu: 'Paneer Tikka Salad, Oats Roti, Brown Rice, Moong Dal Fry',
          dinnerMenu: 'Tofu Stir Fry, Quinoa Pulao, Clear Soup',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Friday',
          lunchMenu: 'Sprouted Moong Salad, Bajra Rotla, Brown Rice, Dal Fry',
          dinnerMenu: 'Grilled Chicken Salad, Hummus, Whole Wheat Pita Bread',
          specialItem: 'Sugar-free Apple Pie',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Saturday',
          lunchMenu: 'Mix Veg Dalia, Boiled Paneer, Beetroot Salad, Butter Milk',
          dinnerMenu: 'Soya Chunk Stir Fry, Multigrain Roti, Yellow Dal',
          isEnabled: true,
        ),
        WeeklyMenuDayModel(
          dayName: 'Sunday',
          lunchMenu: '',
          dinnerMenu: '',
          isEnabled: false,
        ),
      ],
    ),
  ];

  static WeeklyMenuModel? getWeeklyMenuByProviderId(String providerId) {
    try {
      return weeklyMenus.firstWhere((wm) => wm.providerId == providerId);
    } catch (_) {
      return null;
    }
  }
}
