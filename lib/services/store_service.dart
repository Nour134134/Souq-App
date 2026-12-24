
import '../models/store.dart';

class StoreService {
  Store _createStore(
      String id,
      String name,
      String category,
      String image,
      double rating,
      String deliveryTime,
      double deliveryFee,
      ) {
    return Store(
      id: id,
      name: name,
      category: category,
      image: image,
      rating: rating,
      deliveryTime: deliveryTime,
      deliveryFee: deliveryFee,
    );
  }

  late final List<Store> _stores = [
    // ================= RESTAURANTS =================

    _createStore('restaurant_1', "McDonald's", 'Restaurants',
        "assets/images/stores/resturants/McDonald's_SVG_logo.svg.png",
        4.8, '25-35 min', 20),

    _createStore('restaurant_2', 'KFC', 'Restaurants',
        'assets/images/stores/resturants/KFC_Logo_2026.svg.png',
        4.7, '25-35 min', 20),

    _createStore('restaurant_3', 'Pizza Hut', 'Restaurants',
        'assets/images/stores/resturants/Pizza_Hut.svg.png',
        4.6, '30-40 min', 25),

    _createStore('restaurant_4', "Domino's Pizza", 'Restaurants',
        "assets/images/stores/resturants/Domino's_pizza_logo.svg.png",
        4.6, '25-40 min', 25),

    _createStore('restaurant_5', "Papa John's", 'Restaurants',
        "assets/images/stores/resturants/Papa_John's_Logo_2019.svg.png",
        4.5, '30-40 min', 25),

    _createStore('restaurant_6', 'Burger King', 'Restaurants',
        'assets/images/stores/resturants/Burger_King_logo_(1999-2020).svg.png',
        4.5, '25-35 min', 20),

    _createStore('restaurant_7', "Hardee's", 'Restaurants',
        'assets/images/stores/resturants/Hardee_brand_logo.svg.png',
        4.5, '25-35 min', 20),

    _createStore('restaurant_8', 'Cook Door', 'Restaurants',
        'assets/images/stores/resturants/Cook_Door_Logo.png',
        4.4, '25-35 min', 20),

    _createStore('restaurant_9', 'Buffalo Burger', 'Restaurants',
        '', 4.7, '25-35 min', 20),

    _createStore('restaurant_10', 'Bazooka', 'Restaurants',
        '', 4.6, '25-35 min', 20),

    _createStore('restaurant_11', 'Koshary El Tahrir', 'Restaurants',
        'assets/images/stores/resturants/Koshary El Tahrir.png',
        4.5, '20-30 min', 15),

    _createStore('restaurant_12', 'El Shabrawy', 'Restaurants',
        '', 4.4, '20-30 min', 15),

    _createStore('restaurant_13', "Mo'men", 'Restaurants',
        '', 4.4, '25-35 min', 20),

    _createStore('restaurant_14', 'Pizza King', 'Restaurants',
        '', 4.3, '30-40 min', 20),

    _createStore('restaurant_15', "Chili's", 'Restaurants',
        "assets/images/stores/resturants/Chili's.png",
        4.5, '30-45 min', 30),

    _createStore('restaurant_16', 'Heart Attack', 'Restaurants',
        '', 4.4, '25-35 min', 20),

    _createStore('restaurant_17', 'El Sharkawy', 'Restaurants',
        '', 4.3, '20-30 min', 15),

    _createStore('restaurant_18', 'Mori Sushi', 'Restaurants',
        'assets/images/stores/resturants/Mori Sushi.png',
        4.7, '35-45 min', 30),

    _createStore('restaurant_19', 'City Crepe', 'Restaurants',
        'assets/images/stores/resturants/city crepe.png',
        4.4, '25-35 min', 20),

    _createStore('restaurant_20', 'Spectra', 'Restaurants',
        'assets/images/stores/resturants/Spectra.png',
        4.5, '30-40 min', 25),

    // ================= GROCERIES =================

    _createStore('grocery_1', 'Carrefour', 'Groceries',
        'assets/images/stores/Groceries/carrefour.png',
        4.7, '30-45 min', 15),

    _createStore('grocery_2', 'Metro Market', 'Groceries',
        'assets/images/stores/Groceries/Metro Market.png',
        4.6, '25-40 min', 15),

    _createStore('grocery_3', 'Spinneys', 'Groceries',
        'assets/images/stores/Groceries/Spinneys.png',
        4.7, '30-45 min', 20),

    _createStore('grocery_4', 'Seoudi Supermarket', 'Groceries',
        'assets/images/stores/Groceries/Seoudi Supermarket.png',
        4.7, '25-40 min', 15),

    _createStore('grocery_5', 'Gourmet Egypt', 'Groceries',
        'assets/images/stores/Groceries/Gourmet Egypt.png',
        4.8, '30-45 min', 20),

    _createStore('grocery_6', 'Kazyon', 'Groceries',
        'assets/images/stores/Groceries/kazyon-logo.png',
        4.4, '25-35 min', 15),

    _createStore('grocery_7', 'BIM', 'Groceries',
        'assets/images/stores/Groceries/BIM.png',
        4.4, '25-40 min', 15),

    _createStore('grocery_8', 'Hyper One', 'Groceries',
        'assets/images/stores/Groceries/hyper-one-logo.png',
        4.7, '35-50 min', 25),

    _createStore('grocery_9', 'Fathalla Market', 'Groceries',
        '', 4.5, '30-45 min', 20),

    _createStore('grocery_10', 'Awlad Ragab', 'Groceries',
        'assets/images/stores/Groceries/awlad-ragab19225.png',
        4.5, '30-45 min', 20),

    _createStore('grocery_11', 'Kheir Zaman', 'Groceries',
        'assets/images/stores/Groceries/Kheir Zaman.png',
        4.4, '25-40 min', 15),

    _createStore('grocery_12', 'Alfa Market', 'Groceries',
        'assets/images/stores/Groceries/Alfa Market.png',
        4.5, '25-40 min', 15),

    _createStore('grocery_13', 'Mahmoud El Far Market', 'Groceries',
        'assets/images/stores/Groceries/Mahmoud El Far.png',
        4.6, '25-40 min', 15),

    _createStore('grocery_14', 'Abdullah Al Othaim', 'Groceries',
        '', 4.5, '30-45 min', 20),

    _createStore('grocery_15', 'Lulu Hypermarket', 'Groceries',
        'assets/images/stores/Groceries/lulu-hypermarket-logo-png_seeklogo-524675.png',
        4.6, '35-50 min', 25),

    _createStore('grocery_16', 'Panda', 'Groceries',
        '', 4.4, '30-45 min', 20),

    _createStore('grocery_17', 'Al Raya Market', 'Groceries',
        '', 4.4, '25-40 min', 15),

    _createStore('grocery_18', 'Zahran Market', 'Groceries',
        'assets/images/stores/Groceries/Zahran Market.png',
        4.5, '25-40 min', 15),

    _createStore('grocery_19', 'El Fergany Hypermarket', 'Groceries',
        '', 4.5, '30-45 min', 20),

    _createStore('grocery_20', 'Bassem Market', 'Groceries',
        'assets/images/stores/Groceries/Bassem Market.png',
        4.3, '25-40 min', 15),

    // ================= PHARMACIES =================

    _createStore('pharmacy_1', 'El Ezaby Pharmacy', 'Pharmacies',
        'assets/images/stores/Pharmacy/el-ezaby-logo.png',
        4.9, '15-25 min', 10),

    _createStore('pharmacy_2', 'Seif Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Seif Pharmacies.png',
        4.8, '15-25 min', 10),

    _createStore('pharmacy_3', 'Roshdy Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Roshdy Pharmacies.png',
        4.8, '20-30 min', 10),

    _createStore('pharmacy_4', 'Misr Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Misr Pharmacies.png',
        4.7, '20-30 min', 10),

    _createStore('pharmacy_5', 'Care Pharmacies', 'Pharmacies',
        '', 4.7, '15-25 min', 10),

    _createStore('pharmacy_6', 'Yasser Hefny Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Yasser Hefny.png',
        4.6, '20-30 min', 10),

    _createStore('pharmacy_7', 'Zikry Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Zikry Pharmacies.png',
        4.6, '20-30 min', 10),

    _createStore('pharmacy_8', 'Ezz Eldeen Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Ezz Eldeen Pharmacies.png',
        4.6, '20-30 min', 10),

    _createStore('pharmacy_9', 'Wael Samir Pharmacies', 'Pharmacies',
        '', 4.5, '20-30 min', 10),

    _createStore('pharmacy_10', 'Doss Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Doss Pharmacies.png',
        4.5, '20-30 min', 10),

    _createStore('pharmacy_11', 'Delmar & Attalla Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Delmar & Attalla.png',
        4.7, '20-30 min', 10),

    _createStore('pharmacy_12', 'Abdel Maksoud Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Abdel Maksoud.png',
        4.6, '20-30 min', 10),

    _createStore('pharmacy_13', 'Al Zoghbi Pharmacies', 'Pharmacies',
        '', 4.5, '20-30 min', 10),

    _createStore('pharmacy_14', 'Al Serafy Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/Al Serafy.png',
        4.5, '20-30 min', 10),

    _createStore('pharmacy_15', 'El Tarshouby Pharmacies', 'Pharmacies',
        'assets/images/stores/Pharmacy/El Tarshouby.png',
        4.6, '20-30 min', 10),

    _createStore('pharmacy_16', 'Dawaya Pharmacy', 'Pharmacies',
        '', 4.6, '15-25 min', 10),

    _createStore('pharmacy_17', 'Bloom Pharmacy', 'Pharmacies',
        'assets/images/stores/Pharmacy/Bloom Pharmacy.png',
        4.5, '20-30 min', 10),

    _createStore('pharmacy_18', 'Shabrawy Pharmacy', 'Pharmacies',
        '', 4.5, '20-30 min', 10),

    _createStore('pharmacy_19', 'George Pharmacy', 'Pharmacies',
        '', 4.5, '20-30 min', 10),

    _createStore('pharmacy_20', 'Dawaa International', 'Pharmacies',
        '', 4.6, '20-30 min', 10),
  ];

  List<Store> getAllStores() {
    return List.unmodifiable(_stores);
  }

  List<Store> getStoresByCategory(String category) {
    return _stores
        .where((store) => store.category == category)
        .toList();
  }

  Store? getStoreById(String storeId) {
    try {
      return _stores.firstWhere(
            (store) => store.id == storeId,
      );
    } catch (e) {
      return null;
    }
  }
}
