# Flutter Designs World

## Code Showcase

Alongside the static mockups below, this repo is a runnable Flutter app (`lib/`) built with the same architecture
used across my production apps (health_care_app, physiomobile, groovy, bagtalk, city_explorer):

- Named routes via a `RouteGenerator` switch in `utils/routes.dart`
- `ChangeNotifier` providers wired through `MultiProvider`
- A `theme_constants.dart` design system: `AppColors`, `AppTextStyle`, `AppSpacing`, `AppRoundBorder`
- A theme per design (`constants/design_theme.dart`), applied by the router, so shared widgets pick up each
  design's colors
- A shared `common_widgets` library: `AppCard`, `RoundActionButton`, `CustomAppbar`, `AppIconButton`,
  `ProfileAvatarWidget`

The app opens on a **design gallery**. Each card is tagged with what it demonstrates and opens that design's own flow.

<p>
  <img src="screenshots/code/gallery.jpg" width="240" alt="Design gallery" />
</p>

### Finly Wallet

`screens/finance_design`: onboarding, login and signup, a 4-tab bottom navigation (Home with balance card and weekly
spend chart, Cards, Activity, Profile), transaction details, a send-money flow (recipient, amount, review, success)
and an add-card screen.

<p>
  <img src="screenshots/code/finly_home.jpg" width="240" alt="Finly home" />
  <img src="screenshots/code/finly_cards.jpg" width="240" alt="Finly cards" />
  <img src="screenshots/code/finly_send.jpg" width="240" alt="Send money" />
</p>

### Health Care App

`screens/healthcare_design`: a "Find Best Specialists" home, doctor search with a grid of results, and a doctor
profile. A coded version of the `HealthCare App Design` mockup further down.

<p>
  <img src="screenshots/code/health_home.jpg" width="240" alt="Health Care home" />
  <img src="screenshots/code/health_book.jpg" width="240" alt="Book appointment" />
  <img src="screenshots/code/health_doctor.jpg" width="240" alt="Doctor profile" />
</p>

### Bus Booking

`screens/bus_design`: pick a travel date, compare buses, choose a seat on the seat map, review the fare and confirm.

<p>
  <img src="screenshots/code/bus_list.jpg" width="240" alt="Bus list" />
  <img src="screenshots/code/bus_seats.jpg" width="240" alt="Seat selection" />
  <img src="screenshots/code/bus_review.jpg" width="240" alt="Booking review" />
</p>

### E-Commerce Store

`screens/ecommerce_design`: a product grid from the public DummyJSON API with infinite scroll, pull to refresh,
shimmer loading, and a hero animation into a swipeable product detail screen.

<p>
  <img src="screenshots/code/store_hero.gif" width="240" alt="Hero animation" />
  <img src="screenshots/code/store_grid.jpg" width="240" alt="Product grid" />
  <img src="screenshots/code/store_detail.jpg" width="240" alt="Product detail" />
</p>

## Running the app

No backend setup is needed. The E-Commerce Store needs an internet connection; the other designs use mock data.

```bash
flutter pub get
flutter run -d chrome   # or any connected device/simulator
```

```bash
flutter test
```

## Ai Health App Design

<img src="screenshots/alkhamy.jpeg"  width="1080"/>

## Eye-Guard Application Design

<img src="screenshots/eye_guard.jpeg"  width="1080"/>

## HealthCare App Design

<img src="screenshots/health_care.jpeg"  width="1080"/>

## Sigma Sold App Design

<img src="screenshots/sigma_sold.jpeg"  width="1080"/>

## Smart Solar Application Design

<img src="screenshots/smart_solar.jpeg"  width="1080"/>

## Student Plan

<img src="screenshots/student_plan.jpeg"  width="1080"/>