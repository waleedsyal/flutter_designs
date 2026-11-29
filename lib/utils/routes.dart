import 'package:flutter/material.dart';

import '../common_screens/notifications_screen.dart';
import '../models/models.dart';
import '../screens/screens.dart';

class Routes {
  static const String splash = '/';
  static const String gallery = '/gallery';

  static const String notifications = '/notifications';

  static const String healthcareHome = '/healthcare_home';
  static const String healthcareBookAppointment = '/healthcare_book_appointment';
  static const String healthcareSpecialistDetail = '/healthcare_specialist_detail';

  static const String financeOnboarding = '/finance_onboarding';
  static const String financeLogin = '/finance_login';
  static const String financeSignup = '/finance_signup';
  static const String financeHome = '/finance_home';
  static const String financeTransactionDetail = '/finance_transaction_detail';
  static const String financeSendMoneyRecipient = '/finance_send_money_recipient';
  static const String financeSendMoneyAmount = '/finance_send_money_amount';
  static const String financeSendMoneyReview = '/finance_send_money_review';
  static const String financeSendMoneySuccess = '/finance_send_money_success';
  static const String financeAddCard = '/finance_add_card';

  static const String busHome = '/bus_home';
  static const String busSeatSelection = '/bus_seat_selection';
  static const String busBookingReview = '/bus_booking_review';
  static const String busBookingSuccess = '/bus_booking_success';

  static const String ecommerceProducts = '/ecommerce_products';
  static const String ecommerceProductDetail = '/ecommerce_product_detail';
}

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    Widget widget;
    switch (settings.name) {
      case Routes.splash:
        widget = const SplashScreen();
        break;
      case Routes.gallery:
        widget = const DesignGalleryScreen();
        break;
      case Routes.notifications:
        widget = const NotificationsScreen();
        break;

      case Routes.healthcareHome:
        widget = const HealthcareHomeScreen();
        break;
      case Routes.healthcareBookAppointment:
        widget = const BookAppointmentScreen();
        break;
      case Routes.healthcareSpecialistDetail:
        widget = SpecialistDetailScreen(
          specialist: settings.arguments as Specialist,
        );
        break;

      case Routes.financeOnboarding:
        widget = const FinanceOnboardingScreen();
        break;
      case Routes.financeLogin:
        widget = const FinanceLoginScreen();
        break;
      case Routes.financeSignup:
        widget = const FinanceSignupScreen();
        break;
      case Routes.financeHome:
        widget = const FinanceBottomNavigationScreen();
        break;
      case Routes.financeTransactionDetail:
        widget = FinanceTransactionDetailScreen(
          transaction: settings.arguments as Transaction,
        );
        break;
      case Routes.financeSendMoneyRecipient:
        widget = const FinanceSendMoneyRecipientScreen();
        break;
      case Routes.financeSendMoneyAmount:
        widget = FinanceSendMoneyAmountScreen(
          recipient: settings.arguments as String,
        );
        break;
      case Routes.financeSendMoneyReview:
        final args = settings.arguments as Map<String, dynamic>;
        widget = FinanceSendMoneyReviewScreen(
          recipient: args['recipient'] as String,
          amount: args['amount'] as double,
        );
        break;
      case Routes.financeSendMoneySuccess:
        final args = settings.arguments as Map<String, dynamic>;
        widget = FinanceSendMoneySuccessScreen(
          recipient: args['recipient'] as String,
          amount: args['amount'] as double,
        );
        break;
      case Routes.financeAddCard:
        widget = const FinanceAddCardScreen();
        break;

      case Routes.busHome:
        widget = const BusHomeScreen();
        break;
      case Routes.busSeatSelection:
        widget = BusSeatSelectionScreen(bus: settings.arguments as Bus);
        break;
      case Routes.busBookingReview:
        widget = BusBookingReviewScreen(bus: settings.arguments as Bus);
        break;
      case Routes.busBookingSuccess:
        final args = settings.arguments as Map<String, dynamic>;
        widget = BusBookingSuccessScreen(
          bus: args['bus'] as Bus,
          seat: args['seat'] as BusSeat,
        );
        break;

      case Routes.ecommerceProducts:
        widget = Theme(
          data: EcommerceTheme.theme,
          child: const ProductsScreen(),
        );
        break;
      case Routes.ecommerceProductDetail:
        widget = Theme(
          data: EcommerceTheme.theme,
          child: ProductDetailScreen(product: settings.arguments as Product),
        );
        break;

      default:
        widget = const SplashScreen();
    }
    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }
}
