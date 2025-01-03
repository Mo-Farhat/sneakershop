import 'package:flutter/material.dart';
import 'package:sneaker_shop/components/models/shoe.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeShop = [
    Shoe(
        name: 'Court Legacy',
        price: '100',
        imagePath: 'lib/images/NIKE+COURT+LEGACY+(PSV).png'),
    Shoe(
        name: 'Air Jordan Mid',
        price: '250',
        imagePath: 'lib/images/AIR+JORDAN+1+MID+SE.png'),
    Shoe(
        name: 'Air Jordan Womens',
        price: '160',
        imagePath: 'lib/images/WMNS+AIR+JORDAN+1+MID.png'),
    Shoe(
        name: 'Air Jordan Low',
        price: '125',
        imagePath: 'lib/images/AIR+JORDAN+1+LOW.png')
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItem(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItem(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
