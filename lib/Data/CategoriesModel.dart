class CategoryModel {
  final String title;
  final String subTitle;
  final String status;
  final double progress;
  final String imagePath;
  final List<ProductItem> items;

  CategoryModel(this.title, this.subTitle, this.status, this.progress, this.imagePath, this.items);
}

class ProductItem {
  final String name;
  final String price;
  bool isEnabled;

  ProductItem(this.name, this.price, this.isEnabled);
}

final List<CategoryModel> mockProducts = [
  CategoryModel(
    "خضروات وفواكه", "5/6 متاح", "متاح", 0.8, "assets/icons/vegetable.png",
    [
      ProductItem("طماطم طازجة", "1,500 د.ع / كيلو", true),
      ProductItem("خيار بلدي", "1,200 د.ع / كيلو", true),
      ProductItem("بطاطس بيضاء", "800 د.ع / كيلو", true),
      ProductItem("بصل أصفر", "700 د.ع / كيلو", true),
      ProductItem("تفاح أحمر", "3,000 د.ع / كيلو", true),
      ProductItem("برتقال", "2,000 د.ع / كيلو", false),
    ],
  ),
  CategoryModel(
    "لحوم ودواجن", "3/4 متاح", "متاح", 0.75, "assets/icons/meat.png",
    [
      ProductItem("دجاج كامل", "10,000 د.ع / كيلو", true),
      ProductItem("لحم غنم", "18,000 د.ع / كيلو", true),
      ProductItem("سمك نهري", "9,000 د.ع / كيلو", true),
      ProductItem("لحم مفروم", "12,000 د.ع / كيلو", false),
    ],
  ),
  CategoryModel(
    "مواد غذائية", "5/5 متاح", "متاح", 1.0, "assets/icons/cart.png",
    [
      ProductItem("أرز بسمتي", "2,500 د.ع / كيلو", true),
      ProductItem("زيت نباتي", "3,500 د.ع / لتر", true),
      ProductItem("شاي أحمر", "5,000 د.ع / علبة", true),
      ProductItem("سكر", "1,500 د.ع / كيلو", true),
      ProductItem("ملح", "500 د.ع / كيس", true),
    ],
  ),
  CategoryModel(
    "منتجات ألبان", "3/3 متاح", "متاح", 1.0, "assets/icons/milk.png",
    [
      ProductItem("حليب طبيعي", "1,500 د.ع / لتر", true),
      ProductItem("لبن", "1,200 د.ع / علبة", true),
      ProductItem("جبن", "2,500 د.ع / قطعة", true),
    ],
  ),
  CategoryModel(
    "مخبز ومعجنات", "2/2 متاح", "متاح", 1.0, "assets/icons/bread.png",
    [
      ProductItem("خبز صمون", "1,000 د.ع / 10 قطع", true),
      ProductItem("معجنات", "3,000 د.ع / طبق", true),
    ],
  ),
  CategoryModel(
    "منظفات", "2/2 متاح", "متاح", 1.0, "assets/icons/dishwashing.png",
    [
      ProductItem("سائل جلي", "2,500 د.ع / عبوة", true),
      ProductItem("مطهر أرضيات", "3,000 د.ع / عبوة", true),
    ],
  ),
];