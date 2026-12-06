import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/features/ui/pages/home/cubit/home_screen_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/favorite_tab/favorite_tab.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/home_tab/home_tab.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/products_tab/products_tab.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/user_tab/user_tab.dart';

@injectable
class HomeScreenViewModel extends Cubit<HomeScreenState>{
  HomeScreenViewModel():super(HomeScreenInitialState());

  int selectedIndex = 0;
  List<Widget> bodyList = [
    HomeTab(),
    ProductsTab(),
    FavoriteTab(),
    UserTab()
  ];

  void bottomNavOnTab(int index){
    selectedIndex = index;
    emit(HomeScreenChangeState());
  }

}