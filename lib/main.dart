import 'package:drskart/buyer_dashboard/buyer_watchlist_screen.dart';
import 'package:drskart/buyer_dashboard/my_orders_screen.dart';
import 'package:drskart/buyer_dashboard/my_reviews_screen.dart';
import 'package:drskart/buyer_dashboard/my_rfq_requests_screen.dart';
import 'package:drskart/buyer_dashboard/saved_searches_screen.dart';
import 'package:drskart/screens/complete_profile_screen.dart';
import 'package:flutter/material.dart';

import 'buyer_dashboard/buyer_dashboard_screen.dart';
import 'screens/splash_screen.dart';

import 'website/home_screen.dart';
import 'website/featured_equipment_screen.dart';
import 'website/categories_screen.dart';
import 'website/search_screen.dart';
import 'website/search_results_screen.dart';
import 'website/filters_screen.dart';
import 'website/top_sellers_screen.dart';
import 'website/recently_viewed_screen.dart';
import 'website/trending_equipment_screen.dart';
import 'website/todays_deals_screen.dart';
import 'website/popular_categories_screen.dart';
import 'website/blog_listing_screen.dart';
import 'website/contact_us_screen.dart';
import 'website/about_drskart_screen.dart';
import 'website/faq_screen.dart';
import 'website/privacy_policy_screen.dart';
import 'website/side_menu_screen.dart';
import 'buyer_dashboard/product_alerts_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const DrsKartApp());
}

class DrsKartApp extends StatelessWidget {
  const DrsKartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'DrsKart',

      initialRoute: '/splash',

      routes: {
        '/splash': (context) =>
            const SplashScreen(),

        '/home': (context) =>
            const HomeScreen(),

        '/featured': (context) =>
            const FeaturedEquipmentScreen(),

        '/categories': (context) =>
            const CategoriesScreen(),

        '/search': (context) =>
            const SearchScreen(),

        '/search-results': (context) =>
            const SearchResultsScreen(searchQuery: '',),

        '/filters': (context) =>
            const FiltersScreen(),

        '/top-sellers': (context) =>
            const TopSellersScreen(),

        '/recently-viewed': (context) =>
            const RecentlyViewedScreen(),

        '/trending': (context) =>
            const TrendingEquipmentScreen(),

        '/deals': (context) =>
            const TodaysDealsScreen(),

        '/popular-categories': (context) =>
            const PopularCategoriesScreen(),

        '/blog': (context) =>
            const BlogListingScreen(),

        // '/blog-details': (context) =>
        //     const BlogDetailsScreen(),

        '/contact': (context) =>
            const ContactUsScreen(),

        '/about': (context) =>
            const AboutDrsKartScreen(),

        '/faq': (context) =>
            const FaqScreen(),

        '/privacypolicy': (context) =>
            const PrivacyPolicyScreen(),

        '/completeprofile': (context) =>
            const CompleteProfileScreen(),

        '/productalerts': (context) =>
            const ProductAlertsScreen(),

        '/reviews': (context) =>
            const MyReviewsScreen(),

        '/orders': (context) =>
            const MyOrdersScreen(),

        '/savedsearches': (context) =>
            const SavedSearchesScreen(),

        '/side-menu': (context) =>
            const SideMenuScreen(),

        '/watchlist': (context) =>
            const BuyerWatchlistScreen(),

        '/buyer-dashboard': (context) =>
            const BuyerDashboardScreen(),

        '/rfq-requests': (context) =>
            const MyRfqRequestsScreen(),
      },
    );
  }
}




















// import 'package:drskart/screens/almost_there_screen.dart';
// import 'package:drskart/screens/google_account_screen.dart';
// import 'package:drskart/screens/login_screen.dart';
// import 'package:drskart/screens/otp_screen.dart';
// import 'package:flutter/material.dart';
// void main() {
//   runApp(
//     const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LoginScreen(
       
//       ),
//     ),
//   );
// }