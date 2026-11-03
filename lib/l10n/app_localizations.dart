import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// App name
  ///
  /// In en, this message translates to:
  /// **'Top Dub'**
  String get appTitle;

  /// Bottom/rail navigation label
  ///
  /// In en, this message translates to:
  /// **'Rentals'**
  String get navRentals;

  /// Bottom/rail navigation label
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get navJobs;

  /// Router error page
  ///
  /// In en, this message translates to:
  /// **'This page doesn\'t exist.'**
  String get pageNotFound;

  /// Button on the error page
  ///
  /// In en, this message translates to:
  /// **'Go to rentals'**
  String get goToRentals;

  /// Snackbar when the browser can't open a URL
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link.'**
  String get couldNotOpenLink;

  /// Retry button
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Opens the filters sheet
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// Submits the filters
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Resets filters to defaults
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetFilters;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the top_dub backend. Is it running?'**
  String get failureNetwork;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'The search took too long. Try fewer pages.'**
  String get failureTimeout;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'The backend rejected these filters.'**
  String get failureBadRequest;

  /// Error (HTTP 502)
  ///
  /// In en, this message translates to:
  /// **'The listing site couldn\'t be scraped right now.'**
  String get failureUpstream;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'The backend hit an error.'**
  String get failureServer;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'Something went wrong reading the results.'**
  String get failureUnknown;

  /// Rentals app bar title
  ///
  /// In en, this message translates to:
  /// **'Dublin rentals'**
  String get rentalsTitle;

  /// Loading message
  ///
  /// In en, this message translates to:
  /// **'Ranking rentals…'**
  String get rentalsLoading;

  /// Loading hint
  ///
  /// In en, this message translates to:
  /// **'The first search scrapes MyHome.ie and can take a minute. Repeat searches are cached.'**
  String get rentalsLoadingHint;

  /// Semantics label of the progress bar over old results
  ///
  /// In en, this message translates to:
  /// **'Updating ranking'**
  String get rentalsUpdating;

  /// Empty results
  ///
  /// In en, this message translates to:
  /// **'No listings match these filters.'**
  String get rentalsEmpty;

  /// Button in empty state
  ///
  /// In en, this message translates to:
  /// **'Edit filters'**
  String get editFilters;

  /// Results header
  ///
  /// In en, this message translates to:
  /// **'Top {returned} of {total} listings scraped'**
  String rentalsSummary(int returned, int total);

  /// Screen reader announcement when results arrive
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rentals found} =1{1 rental ranked} other{{count} rentals ranked}}'**
  String rentalsAnnouncement(int count);

  /// Expandable notes from the backend
  ///
  /// In en, this message translates to:
  /// **'About this ranking'**
  String get notesTitle;

  /// Visual rank badge
  ///
  /// In en, this message translates to:
  /// **'#{rank}'**
  String rankBadge(int rank);

  /// Spoken rank
  ///
  /// In en, this message translates to:
  /// **'Rank {rank}'**
  String rankSemantics(int rank);

  /// Spoken score
  ///
  /// In en, this message translates to:
  /// **'Score {score} out of 100'**
  String scoreSemantics(int score);

  /// Monthly rent
  ///
  /// In en, this message translates to:
  /// **'{price}/month'**
  String pricePerMonth(String price);

  /// No price
  ///
  /// In en, this message translates to:
  /// **'Price on request'**
  String get priceOnRequest;

  /// Bedrooms
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Studio} =1{1 bed} other{{count} beds}}'**
  String beds(int count);

  /// Bathrooms
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bath} other{{count} baths}}'**
  String baths(int count);

  /// Irish energy rating
  ///
  /// In en, this message translates to:
  /// **'BER {rating}'**
  String berRating(String rating);

  /// Distance to commute target
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String distanceAway(String km);

  /// Public transport stops
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No stops within 1 km} =1{1 stop within 1 km} other{{count} stops within 1 km}}'**
  String transitStops(int count);

  /// Overflow chip for perks
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String morePerks(int count);

  /// Semantics hint for a rental card
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get openDetails;

  /// Section title
  ///
  /// In en, this message translates to:
  /// **'Score breakdown'**
  String get scoreBreakdownTitle;

  /// Label
  ///
  /// In en, this message translates to:
  /// **'Overall score'**
  String get overallScore;

  /// Score component
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get componentValue;

  /// Score component
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get componentLocation;

  /// Score component
  ///
  /// In en, this message translates to:
  /// **'Agent reviews'**
  String get componentReviews;

  /// Score component
  ///
  /// In en, this message translates to:
  /// **'Perks'**
  String get componentPerks;

  /// Help
  ///
  /// In en, this message translates to:
  /// **'Rent compared with the median for the same number of bedrooms.'**
  String get componentValueHelp;

  /// Help
  ///
  /// In en, this message translates to:
  /// **'Distance to your commute target plus nearby Luas, DART and bus stops.'**
  String get componentLocationHelp;

  /// Help
  ///
  /// In en, this message translates to:
  /// **'Google rating of the letting agent.'**
  String get componentReviewsHelp;

  /// Help
  ///
  /// In en, this message translates to:
  /// **'Parking, balcony, bills included and other perks, plus the BER rating.'**
  String get componentPerksHelp;

  /// Score component without data
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// A percentage
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percent(int value);

  /// Component weight
  ///
  /// In en, this message translates to:
  /// **'Weight {value}%'**
  String weightPercent(int value);

  /// Detail deep link without data
  ///
  /// In en, this message translates to:
  /// **'This listing isn\'t in the current results. Run a search first.'**
  String get detailNotFound;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Back to rentals'**
  String get backToRentals;

  /// Button opening MyHome.ie
  ///
  /// In en, this message translates to:
  /// **'Open original listing'**
  String get openListing;

  /// Image semantics label
  ///
  /// In en, this message translates to:
  /// **'Photo of {address}'**
  String listingPhoto(String address);

  /// Section title
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsTitle;

  /// Fact
  ///
  /// In en, this message translates to:
  /// **'Deposit {amount}'**
  String deposit(String amount);

  /// Fact
  ///
  /// In en, this message translates to:
  /// **'Available from {date}'**
  String availableFrom(String date);

  /// Fact
  ///
  /// In en, this message translates to:
  /// **'Listed {date}'**
  String listedOn(String date);

  /// Irish postcode
  ///
  /// In en, this message translates to:
  /// **'Eircode {code}'**
  String eircode(String code);

  /// Fact
  ///
  /// In en, this message translates to:
  /// **'Private landlord'**
  String get privateLandlord;

  /// Agent rating
  ///
  /// In en, this message translates to:
  /// **'{agent}: {rating} ★ from {count} reviews'**
  String agentRating(String agent, String rating, int count);

  /// Agent without rating
  ///
  /// In en, this message translates to:
  /// **'{agent}: no reviews score'**
  String agentNoRating(String agent);

  /// Price context
  ///
  /// In en, this message translates to:
  /// **'Median for this size: {price}'**
  String areaMedian(String price);

  /// Section title
  ///
  /// In en, this message translates to:
  /// **'Perks found'**
  String get perksFoundTitle;

  /// Empty perks
  ///
  /// In en, this message translates to:
  /// **'No perks detected in the description.'**
  String get noPerksFound;

  /// Section title
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionTitle;

  /// Panel title
  ///
  /// In en, this message translates to:
  /// **'Search filters'**
  String get filtersTitle;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Commute to'**
  String get commuteTarget;

  /// Field helper
  ///
  /// In en, this message translates to:
  /// **'e.g. Grand Canal Dock. Defaults to O\'Connell Bridge.'**
  String get commuteTargetHelper;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Min rent (€/month)'**
  String get minRent;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Max rent (€/month)'**
  String get maxRent;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Min beds'**
  String get minBeds;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Max beds'**
  String get maxBeds;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number'**
  String get invalidNumber;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Can\'t be more than the maximum'**
  String get minAboveMax;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Property type'**
  String get propertyType;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get propertyAny;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get propertyApartment;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get propertyHouse;

  /// Perk filter section
  ///
  /// In en, this message translates to:
  /// **'Must have'**
  String get mustHaveTitle;

  /// Weights section
  ///
  /// In en, this message translates to:
  /// **'What matters most'**
  String get weightsTitle;

  /// Weights helper
  ///
  /// In en, this message translates to:
  /// **'Weights are relative; they don\'t need to add up to 100%.'**
  String get weightsHelp;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advancedTitle;

  /// Slider label
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page to scrape} other{{count} pages to scrape}}'**
  String pagesToScrape(int count);

  /// Slider helper
  ///
  /// In en, this message translates to:
  /// **'20 listings per page. More pages give better price medians but take longer.'**
  String get pagesHelp;

  /// Switch
  ///
  /// In en, this message translates to:
  /// **'Read full listings'**
  String get readFullListings;

  /// Switch helper
  ///
  /// In en, this message translates to:
  /// **'Needed to detect perks. Slower.'**
  String get readFullListingsHelp;

  /// Switch
  ///
  /// In en, this message translates to:
  /// **'Score public transport'**
  String get scoreTransit;

  /// Switch helper
  ///
  /// In en, this message translates to:
  /// **'Counts Luas, DART and bus stops from OpenStreetMap.'**
  String get scoreTransitHelp;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get perkParking;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Balcony'**
  String get perkBalcony;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Garden'**
  String get perkGarden;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Furnished'**
  String get perkFurnished;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Dishwasher'**
  String get perkDishwasher;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Washing machine'**
  String get perkWashingMachine;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Dryer'**
  String get perkDryer;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Ensuite'**
  String get perkEnsuite;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get perkGym;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Concierge'**
  String get perkConcierge;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Lift'**
  String get perkLift;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Bike storage'**
  String get perkBikeStorage;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get perkStorage;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Pets allowed'**
  String get perkPetsAllowed;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Bills included'**
  String get perkBillsIncluded;

  /// Perk
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi included'**
  String get perkWifiIncluded;

  /// Jobs app bar title
  ///
  /// In en, this message translates to:
  /// **'Irish jobs'**
  String get jobsTitle;

  /// Initial state
  ///
  /// In en, this message translates to:
  /// **'Search LinkedIn and Jooble for jobs in Ireland.'**
  String get jobsIdle;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Start a search'**
  String get jobsStartSearch;

  /// Loading
  ///
  /// In en, this message translates to:
  /// **'Searching job boards…'**
  String get jobsLoading;

  /// Empty
  ///
  /// In en, this message translates to:
  /// **'No jobs match. Try fewer filters, or search the other boards above.'**
  String get jobsEmpty;

  /// Results header and announcement
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No jobs} =1{1 job, newest first} other{{count} jobs, newest first}}'**
  String jobsSummary(int count);

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesTitle;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Search elsewhere'**
  String get searchElsewhere;

  /// Link chip tooltip
  ///
  /// In en, this message translates to:
  /// **'Search on {site}'**
  String searchOn(String site);

  /// Status of a job source
  ///
  /// In en, this message translates to:
  /// **'{source}: {status}'**
  String sourceStatus(String source, String status);

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Keywords (required)'**
  String get jobKeywords;

  /// Field helper
  ///
  /// In en, this message translates to:
  /// **'e.g. python backend'**
  String get jobKeywordsHelper;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Enter keywords to search'**
  String get jobKeywordsRequired;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get jobLocation;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Workplace'**
  String get workplaceTitle;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'On-site'**
  String get workplaceOnsite;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get workplaceRemote;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Hybrid'**
  String get workplaceHybrid;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get postedTitle;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get postedAny;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Past 24 hours'**
  String get postedDay;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Past week'**
  String get postedWeek;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Past month'**
  String get postedMonth;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experienceTitle;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Internship'**
  String get experienceInternship;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Entry level'**
  String get experienceEntry;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Associate'**
  String get experienceAssociate;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Mid-senior'**
  String get experienceMidSenior;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Director'**
  String get experienceDirector;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Executive'**
  String get experienceExecutive;

  /// Section
  ///
  /// In en, this message translates to:
  /// **'Job type'**
  String get jobTypeTitle;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Full-time'**
  String get jobTypeFullTime;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Part-time'**
  String get jobTypePartTime;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get jobTypeContract;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get jobTypeTemporary;

  /// Option
  ///
  /// In en, this message translates to:
  /// **'Internship'**
  String get jobTypeInternship;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Min salary (€/year)'**
  String get salaryMin;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Radius (km)'**
  String get radiusKm;

  /// Field label
  ///
  /// In en, this message translates to:
  /// **'Exclude title words'**
  String get excludeWords;

  /// Field helper
  ///
  /// In en, this message translates to:
  /// **'Comma separated, e.g. lead, principal'**
  String get excludeWordsHelper;

  /// Job fact
  ///
  /// In en, this message translates to:
  /// **'Posted {date}'**
  String jobPostedOn(String date);

  /// Semantics hint for a job tile
  ///
  /// In en, this message translates to:
  /// **'Opens in your browser'**
  String get openJob;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
