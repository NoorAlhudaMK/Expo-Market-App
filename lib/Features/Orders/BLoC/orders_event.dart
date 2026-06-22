abstract class OrdersEvent {}

class FetchOrders extends OrdersEvent {
  final bool isCompleted; // لإرسال حالة التاب (الحالية false، المكتملة true)
  FetchOrders({this.isCompleted = false});
}