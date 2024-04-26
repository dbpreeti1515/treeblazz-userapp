import '../../data/models/products.dart';
import 'enum.dart';
import 'app_images.dart';

class AppList {
  // Product Img
  static List<String> productsImg = [
    AppImages.organicCBDFlower,
    AppImages.preRolls,
    AppImages.edibles,
    AppImages.cartridges,
    AppImages.bong,
    AppImages.vap,
    AppImages.hempCBD,
    AppImages.preRolls,
  ];

  // List of Products
  // static List<Products> products = [
  //   Products(
  //     "Organic CBD Flower Cured With Terpenes",
  //     250,
  //     "Organic CBD Flower Cured With Terpenes in the aromatic delight of our premium cannabis flower, meticulously cultivated and expertly harvested to deliver unparalleled quality and potency. Available in a variety of strains to suit your mood and preferences, GreenGrove Herbal Bliss invites you to elevate your senses and embark on a journey of blissful relaxation and euphoria.",
  //     5.0,
  //     [
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //       AppImages.organicCBDFlower,
  //     ],
  //     ProductCategory.flower,
  //   ),
  //   Products(
  //     "GreenGrove Concentrates - Pure Extracts",
  //     59,
  //     "Experience the pinnacle of potency with our premium cannabis concentrates. Carefully crafted using state-of-the-art extraction methods, GreenGrove Concentrates offer a potent and pure experience that is second to none. Whether you prefer wax, shatter, or live resin, our concentrates deliver exceptional flavor and effects for a truly elevated experience.",
  //     4.9,
  //     [
  //       AppImages.conical,
  //       AppImages.conical,
  //       AppImages.conical,
  //       AppImages.conical
  //     ],
  //     ProductCategory.smoking,
  //   ),
  //   Products(
  //     "GreenGrove Edibles - Delectable Treats",
  //     29,
  //     "Satisfy your cravings with our delicious selection of cannabis-infused edibles. From gourmet chocolates to tantalizing gummies, GreenGrove Edibles offer a mouthwatering array of treats to indulge your senses. Made with premium ingredients and precisely dosed for consistency, our edibles provide a delightful experience that's perfect for any occasion.",
  //     4.7,
  //     [
  //       AppImages.edibles,
  //       AppImages.edibles,
  //       AppImages.edibles,
  //       AppImages.edibles,
  //     ],
  //     ProductCategory.edibles,
  //   ),
  //   Products(
  //     "Organic CBD Flower Cured With Terpenes",
  //     240,
  //     "Discover the therapeutic benefits of organic CBD flower infused with aromatic terpenes. Grown with care and cured to perfection, our CBD flower offers a natural and holistic solution for relaxation, pain relief, and stress reduction. Experience the soothing effects of CBD combined with the aromatic nuances of terpenes for a truly blissful experience.",
  //     4.6,
  //     productsImg,
  //     ProductCategory.flower,
  //   ),
  // ];

  // List of profile features
  static List profileOptionsList = [
    [
      "Delivery Address",
      "/myAddress",
    ],
    [
      "Change Password",
      "/changePassword",
    ],
    [
      "Help",
      "/support",
    ],
    [
      "Terms and Conditions",
      "/tandc",
    ],
    [
      "Privacy Polices",
      "/privacy",
    ],
    [
      "FAQ",
      "/faq",
    ],
    ["Rate Our Application", "/"],
    ["Sign Out", "/signin"],
  ];
}
