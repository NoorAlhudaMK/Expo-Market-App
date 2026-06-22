class OrderModel {
  final String id;
  final String customerName;
  final String status; // "جاري التجهيز", "في الطريق", "مكتملة"
  final String total;
  final bool isCompleted;

  OrderModel({required this.id, required this.customerName, required this.status, required this.total, required this.isCompleted});
}