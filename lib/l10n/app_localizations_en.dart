// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Top Dub';

  @override
  String get navRentals => 'Rentals';

  @override
  String get navJobs => 'Jobs';

  @override
  String get pageNotFound => 'This page doesn\'t exist.';

  @override
  String get goToRentals => 'Go to rentals';

  @override
  String get couldNotOpenLink => 'Couldn\'t open the link.';

  @override
  String get retry => 'Try again';

  @override
  String get filters => 'Filters';

  @override
  String get search => 'Search';

  @override
  String get resetFilters => 'Reset';

  @override
  String get failureNetwork => 'Can\'t reach the top_dub backend. Is it running?';

  @override
  String get failureTimeout => 'The search took too long. Try fewer pages.';

  @override
  String get failureBadRequest => 'The backend rejected these filters.';

  @override
  String get failureUpstream => 'The listing site couldn\'t be scraped right now.';

  @override
  String get failureServer => 'The backend hit an error.';

  @override
  String get failureUnknown => 'Something went wrong reading the results.';

  @override
  String get rentalsTitle => 'Dublin rentals';

  @override
  String get rentalsLoading => 'Ranking rentals…';

  @override
  String get rentalsLoadingHint =>
      'The first search scrapes MyHome.ie and can take a minute. Repeat searches are cached.';

  @override
  String get rentalsUpdating => 'Updating ranking';

  @override
  String get rentalsEmpty => 'No listings match these filters.';

  @override
  String get editFilters => 'Edit filters';

  @override
  String rentalsSummary(int returned, int total) {
    return 'Top $returned of $total listings scraped';
  }

  @override
  String rentalsAnnouncement(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rentals ranked',
      one: '1 rental ranked',
      zero: 'No rentals found',
    );
    return '$_temp0';
  }

  @override
  String get notesTitle => 'About this ranking';

  @override
  String rankBadge(int rank) {
    return '#$rank';
  }

  @override
  String rankSemantics(int rank) {
    return 'Rank $rank';
  }

  @override
  String scoreSemantics(int score) {
    return 'Score $score out of 100';
  }

  @override
  String pricePerMonth(String price) {
    return '$price/month';
  }

  @override
  String get priceOnRequest => 'Price on request';

  @override
  String beds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beds',
      one: '1 bed',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String baths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count baths', one: '1 bath');
    return '$_temp0';
  }

  @override
  String berRating(String rating) {
    return 'BER $rating';
  }

  @override
  String distanceAway(String km) {
    return '$km km away';
  }

  @override
  String transitStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops within 1 km',
      one: '1 stop within 1 km',
      zero: 'No stops within 1 km',
    );
    return '$_temp0';
  }

  @override
  String morePerks(int count) {
    return '+$count more';
  }

  @override
  String get openDetails => 'Show details';

  @override
  String get scoreBreakdownTitle => 'Score breakdown';

  @override
  String get overallScore => 'Overall score';

  @override
  String get componentValue => 'Value';

  @override
  String get componentLocation => 'Location';

  @override
  String get componentReviews => 'Agent reviews';

  @override
  String get componentPerks => 'Perks';

  @override
  String get componentValueHelp => 'Rent compared with the median for the same number of bedrooms.';

  @override
  String get componentLocationHelp => 'Distance to your commute target plus nearby Luas, DART and bus stops.';

  @override
  String get componentReviewsHelp => 'Google rating of the letting agent.';

  @override
  String get componentPerksHelp => 'Parking, balcony, bills included and other perks, plus the BER rating.';

  @override
  String get noData => 'No data';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String weightPercent(int value) {
    return 'Weight $value%';
  }

  @override
  String get detailNotFound => 'This listing isn\'t in the current results. Run a search first.';

  @override
  String get backToRentals => 'Back to rentals';

  @override
  String get openListing => 'Open original listing';

  @override
  String listingPhoto(String address) {
    return 'Photo of $address';
  }

  @override
  String get detailsTitle => 'Details';

  @override
  String deposit(String amount) {
    return 'Deposit $amount';
  }

  @override
  String availableFrom(String date) {
    return 'Available from $date';
  }

  @override
  String listedOn(String date) {
    return 'Listed $date';
  }

  @override
  String eircode(String code) {
    return 'Eircode $code';
  }

  @override
  String get privateLandlord => 'Private landlord';

  @override
  String agentRating(String agent, String rating, int count) {
    return '$agent: $rating ★ from $count reviews';
  }

  @override
  String agentNoRating(String agent) {
    return '$agent: no reviews score';
  }

  @override
  String areaMedian(String price) {
    return 'Median for this size: $price';
  }

  @override
  String get perksFoundTitle => 'Perks found';

  @override
  String get noPerksFound => 'No perks detected in the description.';

  @override
  String get descriptionTitle => 'Description';

  @override
  String get filtersTitle => 'Search filters';

  @override
  String get commuteTarget => 'Commute to';

  @override
  String get commuteTargetHelper => 'e.g. Grand Canal Dock. Defaults to O\'Connell Bridge.';

  @override
  String get minRent => 'Min rent (€/month)';

  @override
  String get maxRent => 'Max rent (€/month)';

  @override
  String get minBeds => 'Min beds';

  @override
  String get maxBeds => 'Max beds';

  @override
  String get invalidNumber => 'Enter a whole number';

  @override
  String get minAboveMax => 'Can\'t be more than the maximum';

  @override
  String get propertyType => 'Property type';

  @override
  String get propertyAny => 'Any';

  @override
  String get propertyApartment => 'Apartment';

  @override
  String get propertyHouse => 'House';

  @override
  String get mustHaveTitle => 'Must have';

  @override
  String get weightsTitle => 'What matters most';

  @override
  String get weightsHelp => 'Weights are relative; they don\'t need to add up to 100%.';

  @override
  String get advancedTitle => 'Advanced';

  @override
  String pagesToScrape(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages to scrape',
      one: '1 page to scrape',
    );
    return '$_temp0';
  }

  @override
  String get pagesHelp => '20 listings per page. More pages give better price medians but take longer.';

  @override
  String get readFullListings => 'Read full listings';

  @override
  String get readFullListingsHelp => 'Needed to detect perks. Slower.';

  @override
  String get scoreTransit => 'Score public transport';

  @override
  String get scoreTransitHelp => 'Counts Luas, DART and bus stops from OpenStreetMap.';

  @override
  String get perkParking => 'Parking';

  @override
  String get perkBalcony => 'Balcony';

  @override
  String get perkGarden => 'Garden';

  @override
  String get perkFurnished => 'Furnished';

  @override
  String get perkDishwasher => 'Dishwasher';

  @override
  String get perkWashingMachine => 'Washing machine';

  @override
  String get perkDryer => 'Dryer';

  @override
  String get perkEnsuite => 'Ensuite';

  @override
  String get perkGym => 'Gym';

  @override
  String get perkConcierge => 'Concierge';

  @override
  String get perkLift => 'Lift';

  @override
  String get perkBikeStorage => 'Bike storage';

  @override
  String get perkStorage => 'Storage';

  @override
  String get perkPetsAllowed => 'Pets allowed';

  @override
  String get perkBillsIncluded => 'Bills included';

  @override
  String get perkWifiIncluded => 'Wi-Fi included';

  @override
  String get jobsTitle => 'Irish jobs';

  @override
  String get jobsIdle => 'Search LinkedIn for jobs in Ireland.';

  @override
  String get jobsStartSearch => 'Start a search';

  @override
  String get jobsLoading => 'Searching job boards…';

  @override
  String get jobsEmpty => 'No jobs match. Try fewer filters, or search the other boards above.';

  @override
  String jobsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs, newest first',
      one: '1 job, newest first',
      zero: 'No jobs',
    );
    return '$_temp0';
  }

  @override
  String get sourcesTitle => 'Sources';

  @override
  String get searchElsewhere => 'Search elsewhere';

  @override
  String searchOn(String site) {
    return 'Search on $site';
  }

  @override
  String sourceStatus(String source, String status) {
    return '$source: $status';
  }

  @override
  String get jobKeywords => 'Keywords (required)';

  @override
  String get jobKeywordsHelper => 'e.g. python backend';

  @override
  String get jobKeywordsRequired => 'Enter keywords to search';

  @override
  String get jobLocation => 'Location';

  @override
  String get workplaceTitle => 'Workplace';

  @override
  String get workplaceOnsite => 'On-site';

  @override
  String get workplaceRemote => 'Remote';

  @override
  String get workplaceHybrid => 'Hybrid';

  @override
  String get postedTitle => 'Posted';

  @override
  String get postedAny => 'Any time';

  @override
  String get postedDay => 'Past 24 hours';

  @override
  String get postedWeek => 'Past week';

  @override
  String get postedMonth => 'Past month';

  @override
  String get experienceTitle => 'Experience';

  @override
  String get experienceInternship => 'Internship';

  @override
  String get experienceEntry => 'Entry level';

  @override
  String get experienceAssociate => 'Associate';

  @override
  String get experienceMidSenior => 'Mid-senior';

  @override
  String get experienceDirector => 'Director';

  @override
  String get experienceExecutive => 'Executive';

  @override
  String get jobTypeTitle => 'Job type';

  @override
  String get jobTypeFullTime => 'Full-time';

  @override
  String get jobTypePartTime => 'Part-time';

  @override
  String get jobTypeContract => 'Contract';

  @override
  String get jobTypeTemporary => 'Temporary';

  @override
  String get jobTypeInternship => 'Internship';

  @override
  String get salaryMin => 'Min salary (€/year)';

  @override
  String get radiusKm => 'Radius (km)';

  @override
  String get excludeWords => 'Exclude title words';

  @override
  String get excludeWordsHelper => 'Comma separated, e.g. lead, principal';

  @override
  String jobPostedOn(String date) {
    return 'Posted $date';
  }

  @override
  String get openJob => 'Shows the full job details';

  @override
  String get themeTooltip => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get navNews => 'News';

  @override
  String get navPlaces => 'Places';

  @override
  String get newsTitle => 'Irish news';

  @override
  String get newsScopeLabel => 'Region';

  @override
  String get newsScopeIreland => 'All Ireland';

  @override
  String get newsScopeDublin => 'Dublin';

  @override
  String get newsFilterLabel => 'Filter headlines';

  @override
  String get newsClearFilter => 'Clear filter';

  @override
  String get newsRefresh => 'Refresh';

  @override
  String get newsLoading => 'Loading the latest headlines…';

  @override
  String newsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stories, newest first',
      one: '1 story, newest first',
      zero: 'No stories',
    );
    return '$_temp0';
  }

  @override
  String get newsEmpty => 'No stories match. Try another filter or region.';

  @override
  String newsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '1 min ago',
      zero: 'Just now',
    );
    return '$_temp0';
  }

  @override
  String newsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count hours ago', one: '1 hour ago');
    return '$_temp0';
  }

  @override
  String get newsOpenStory => 'Opens the full story in your browser';

  @override
  String get placesTitle => 'Places to visit';

  @override
  String get placesRegionLabel => 'Region';

  @override
  String get placesRegionDublin => 'Dublin';

  @override
  String get placesRegionIreland => 'All of Ireland';

  @override
  String get placesCategoryLabel => 'Category';

  @override
  String get placesCategoryAll => 'All';

  @override
  String get placesCategoryHistory => 'History';

  @override
  String get placesCategoryMuseum => 'Museums';

  @override
  String get placesCategoryNature => 'Nature';

  @override
  String get placesCategoryLandmark => 'Landmarks';

  @override
  String get placesCategoryExperience => 'Experiences';

  @override
  String get placesLoading => 'Finding the best places…';

  @override
  String placesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places, most famous first',
      one: '1 place, most famous first',
      zero: 'No places',
    );
    return '$_temp0';
  }

  @override
  String get placesEmpty => 'No places in this category yet.';

  @override
  String placesDistance(String km) {
    return '$km km from the city centre';
  }

  @override
  String placesLanguages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'On Wikipedia in $count languages',
      one: 'On Wikipedia in 1 language',
    );
    return '$_temp0';
  }

  @override
  String get placesReadMore => 'Read more';

  @override
  String placesReadMoreAbout(String name) {
    return 'Read more about $name on Wikipedia';
  }

  @override
  String get placesMap => 'Map';

  @override
  String placesMapOf(String name) {
    return 'Show $name on a map';
  }

  @override
  String get placesAttribution =>
      'Ranked by how many Wikipedia language editions cover each place. Summaries and photos from Wikipedia (CC BY-SA).';

  @override
  String get placesShowAll => 'Show all categories';

  @override
  String get navHome => 'Home';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeSubtitle => 'Here\'s what\'s happening in Dublin today.';

  @override
  String get homeTopRentals => 'Top rentals';

  @override
  String get homeLatestNews => 'Latest news';

  @override
  String get homeFindJob => 'Find your next job';

  @override
  String get homeFindJobHint => 'Search several Irish job boards at once.';

  @override
  String get homeJobExample => 'e.g. Flutter developer';

  @override
  String get homeSeeAll => 'See all';

  @override
  String homeSeeAllSection(String section) {
    return 'See all $section';
  }

  @override
  String get homeSectionError => 'Couldn\'t load this section.';

  @override
  String get homeSectionEmpty => 'Nothing here yet.';

  @override
  String get jobDetailLoading => 'Loading job details…';

  @override
  String get jobRequirementsTitle => 'Requirements';

  @override
  String get jobResponsibilitiesTitle => 'Responsibilities';

  @override
  String get previousPhoto => 'Previous photo';

  @override
  String get nextPhoto => 'Next photo';

  @override
  String openOnSite(String site) {
    return 'Open on $site';
  }

  @override
  String jobSeniority(String value) {
    return 'Seniority: $value';
  }

  @override
  String jobEmploymentType(String value) {
    return 'Employment type: $value';
  }

  @override
  String jobFunction(String value) {
    return 'Function: $value';
  }

  @override
  String jobIndustries(String value) {
    return 'Industry: $value';
  }

  @override
  String listingPhotoOf(int index, int count, String address) {
    return 'Photo $index of $count of $address';
  }
}
