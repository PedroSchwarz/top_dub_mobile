import 'package:top_dub/features/jobs/data/job_models.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';

/// Shaped like a real `GET /rentals/search` response.
final rentalSearchJson = <String, dynamic>{
  'total_scraped': 40,
  'returned': 2,
  'weights': {'value': 0.35, 'location': 0.35, 'reviews': 0.1, 'perks': 0.2},
  'notes': ['Location is scored at locality level'],
  'results': [
    {
      'rank': 1,
      'score': 0.8123,
      'breakdown': {'value': 0.71, 'location': 0.93, 'reviews': null, 'perks': 0.64},
      'perks_found': ['parking', 'balcony', 'dishwasher', 'washing_machine', 'gym'],
      'distance_km': 1.24,
      'transit_stops_nearby': 12,
      'agent_rating': 4.6,
      'agent_rating_count': 88,
      'area_median_price': 2400,
      'listing': {
        'id': '4801234',
        'source': 'myhome',
        'url': 'https://www.myhome.ie/rentals/brochure/4801234',
        'address': 'Apartment 12, Hanover Quay, Grand Canal Dock, Dublin 2',
        'locality': 'Grand Canal Dock',
        'price_monthly': 2300,
        'beds': 2,
        'baths': 2,
        'ber': 'A3',
        'agent': 'Sherry FitzGerald',
        'is_private_landlord': false,
        'description': 'Bright apartment with balcony and parking.',
        'features': ['Allocated parking', 'Balcony'],
        'photo': null,
      },
    },
    {
      'rank': 2,
      'score': 0.41,
      'breakdown': {'value': 0.4, 'location': 0.42, 'reviews': null, 'perks': null},
      'perks_found': <String>[],
      'distance_km': null,
      'transit_stops_nearby': null,
      'listing': {
        'id': '4805678',
        'source': 'myhome',
        'url': 'https://www.myhome.ie/rentals/brochure/4805678',
        'address': 'Main Street, Swords, Co. Dublin',
        'price_monthly': null,
        'beds': 0,
        'is_private_landlord': true,
      },
    },
  ],
};

RentalSearchResult get rentalResult => RentalSearchResult.fromJson(rentalSearchJson);

RankedListing get topListing => rentalResult.results.first;

final jobSearchJson = <String, dynamic>{
  'filters': {'q': 'python', 'location': 'Dublin'},
  'total': 1,
  'sources': {'linkedin': 'ok (1)', 'indeed': 'error: HTTP 403'},
  'search_links': {'indeed': 'https://ie.indeed.com/jobs?q=python', 'glassdoor': 'https://www.glassdoor.ie/Job'},
  'results': [
    {
      'id': 'li-1',
      'source': 'linkedin',
      'title': 'Senior Python Engineer',
      'company': 'Acme',
      'location': 'Dublin, County Dublin, Ireland',
      'url': 'https://www.linkedin.com/jobs/view/1',
      'posted_at': '2026-11-01',
    },
  ],
};

JobSearchResult get jobResult => JobSearchResult.fromJson(jobSearchJson);

/// Shaped like a real `GET /jobs/{id}` response.
final jobDetailJson = <String, dynamic>{
  'id': 'li-1',
  'url': 'https://www.linkedin.com/jobs/view/1',
  'title': 'Senior Python Engineer',
  'company': 'Acme',
  'location': 'Dublin, County Dublin, Ireland',
  'description': 'About the role\nRequirements\n• 5+ years of Python\n• FastAPI',
  'requirements': ['5+ years of Python', 'FastAPI'],
  'responsibilities': ['Build APIs'],
  'seniority': 'Mid-Senior level',
  'employment_type': 'Full-time',
  'job_function': null,
  'industries': 'Software Development',
  'applicants': '66 applicants',
  'posted_ago': '1 day ago',
  'salary': null,
};

JobDetail get jobDetail => JobDetail.fromJson(jobDetailJson);

/// Shaped like a real `GET /news` response.
final newsJson = <String, dynamic>{
  'scope': 'ireland',
  'total': 2,
  'sources': {'rte': 'ok (1)', 'dublinlive': 'ok (1)', 'irishexaminer': 'error: HTTP 503'},
  'results': [
    {
      'id': 'dublinlive:abc',
      'source': 'dublinlive',
      'title': 'Luas Green line delays after collision in Ranelagh',
      'url': 'https://www.dublinlive.ie/news/luas-1',
      'summary': 'Services between Ranelagh and Dundrum were suspended.',
      'published_at': '2026-11-03T17:40:00+00:00',
      'image': null,
      'category': 'Dublin News',
      'dublin': true,
    },
    {
      'id': 'rte:def',
      'source': 'rte',
      'title': 'Cork harbour plan approved',
      'url': 'https://www.rte.ie/news/cork-1',
      'published_at': '2026-11-01T09:00:00+00:00',
      'dublin': false,
    },
  ],
};

NewsResult get newsResult => NewsResult.fromJson(newsJson);

/// Shaped like a real `GET /places` response.
final placesJson = <String, dynamic>{
  'region': 'dublin',
  'category': null,
  'total': 2,
  'notes': ['Ranked by how many Wikipedia language editions cover each place.'],
  'results': [
    {
      'id': 'Q1',
      'rank': 1,
      'name': 'Dublin Castle',
      'category': 'history',
      'region': 'dublin',
      'summary': 'Dublin Castle is a major Irish government complex and tourist attraction.',
      'image': null,
      'lat': 53.343,
      'lon': -6.267,
      'distance_km': 0.7,
      'languages': 38,
      'popularity': 0.73,
      'wikipedia_url': 'https://en.wikipedia.org/wiki/Dublin_Castle',
      'maps_url': 'https://www.google.com/maps/search/?api=1&query=53.343,-6.267',
    },
    {
      'id': 'Q2',
      'rank': 2,
      'name': 'Book of Kells',
      'category': 'museum',
      'region': 'dublin',
      'languages': 1,
      'popularity': 0.02,
      'wikipedia_url': 'https://en.wikipedia.org/wiki/Book_of_Kells',
    },
  ],
};

PlacesResult get placesResult => PlacesResult.fromJson(placesJson);
