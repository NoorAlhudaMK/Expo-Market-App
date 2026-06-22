abstract class CategoriesState {}
class ProductsLoading extends CategoriesState {}
class ProductsLoaded extends CategoriesState {
  final List<dynamic> products;
  ProductsLoaded(this.products);
}