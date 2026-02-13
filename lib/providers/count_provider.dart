import 'package:flutter/cupertino.dart';

class sliderprovider extends ChangeNotifier{
int _count=0;
int get count=>_count;
void valueincrement(){
_count++;
notifyListeners();
}
void valuedricement(){
  _count--;
  notifyListeners();
}
}