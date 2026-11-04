// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Top Dub';

  @override
  String get navRentals => 'Aluguéis';

  @override
  String get navJobs => 'Empregos';

  @override
  String get pageNotFound => 'Esta página não existe.';

  @override
  String get goToRentals => 'Ir para aluguéis';

  @override
  String get couldNotOpenLink => 'Não foi possível abrir o link.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get filters => 'Filtros';

  @override
  String get search => 'Buscar';

  @override
  String get resetFilters => 'Limpar';

  @override
  String get failureNetwork => 'Não foi possível acessar o backend top_dub. Ele está rodando?';

  @override
  String get failureTimeout => 'A busca demorou demais. Tente menos páginas.';

  @override
  String get failureBadRequest => 'O backend rejeitou estes filtros.';

  @override
  String get failureUpstream => 'Não foi possível ler o site de anúncios agora.';

  @override
  String get failureServer => 'O backend encontrou um erro.';

  @override
  String get failureUnknown => 'Algo deu errado ao ler os resultados.';

  @override
  String get rentalsTitle => 'Aluguéis em Dublin';

  @override
  String get rentalsLoading => 'Ranqueando aluguéis…';

  @override
  String get rentalsLoadingHint =>
      'A primeira busca lê o MyHome.ie e pode levar um minuto. Buscas repetidas ficam em cache.';

  @override
  String get rentalsUpdating => 'Atualizando ranking';

  @override
  String get rentalsEmpty => 'Nenhum anúncio corresponde a estes filtros.';

  @override
  String get editFilters => 'Editar filtros';

  @override
  String rentalsSummary(int returned, int total) {
    return 'Top $returned de $total anúncios lidos';
  }

  @override
  String rentalsAnnouncement(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aluguéis ranqueados',
      one: '1 aluguel ranqueado',
      zero: 'Nenhum aluguel encontrado',
    );
    return '$_temp0';
  }

  @override
  String get notesTitle => 'Sobre este ranking';

  @override
  String rankBadge(int rank) {
    return '#$rank';
  }

  @override
  String rankSemantics(int rank) {
    return 'Posição $rank';
  }

  @override
  String scoreSemantics(int score) {
    return 'Nota $score de 100';
  }

  @override
  String pricePerMonth(String price) {
    return '$price/mês';
  }

  @override
  String get priceOnRequest => 'Preço sob consulta';

  @override
  String beds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quartos',
      one: '1 quarto',
      zero: 'Estúdio',
    );
    return '$_temp0';
  }

  @override
  String baths(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count banheiros', one: '1 banheiro');
    return '$_temp0';
  }

  @override
  String berRating(String rating) {
    return 'BER $rating';
  }

  @override
  String distanceAway(String km) {
    return 'a $km km';
  }

  @override
  String transitStops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paradas a 1 km',
      one: '1 parada a 1 km',
      zero: 'Nenhuma parada a 1 km',
    );
    return '$_temp0';
  }

  @override
  String morePerks(int count) {
    return '+$count';
  }

  @override
  String get openDetails => 'Ver detalhes';

  @override
  String get scoreBreakdownTitle => 'Composição da nota';

  @override
  String get overallScore => 'Nota geral';

  @override
  String get componentValue => 'Custo-benefício';

  @override
  String get componentLocation => 'Localização';

  @override
  String get componentReviews => 'Avaliações da imobiliária';

  @override
  String get componentPerks => 'Extras';

  @override
  String get componentValueHelp => 'Aluguel comparado à mediana para o mesmo número de quartos.';

  @override
  String get componentLocationHelp => 'Distância até o seu destino mais paradas de Luas, DART e ônibus próximas.';

  @override
  String get componentReviewsHelp => 'Nota do Google da imobiliária.';

  @override
  String get componentPerksHelp => 'Vaga, varanda, contas incluídas e outros extras, mais a classificação BER.';

  @override
  String get noData => 'Sem dados';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String weightPercent(int value) {
    return 'Peso $value%';
  }

  @override
  String get detailNotFound => 'Este anúncio não está nos resultados atuais. Faça uma busca primeiro.';

  @override
  String get backToRentals => 'Voltar para aluguéis';

  @override
  String get openListing => 'Abrir anúncio original';

  @override
  String listingPhoto(String address) {
    return 'Foto de $address';
  }

  @override
  String get detailsTitle => 'Detalhes';

  @override
  String deposit(String amount) {
    return 'Caução $amount';
  }

  @override
  String availableFrom(String date) {
    return 'Disponível a partir de $date';
  }

  @override
  String listedOn(String date) {
    return 'Anunciado em $date';
  }

  @override
  String eircode(String code) {
    return 'Eircode $code';
  }

  @override
  String get privateLandlord => 'Proprietário particular';

  @override
  String agentRating(String agent, String rating, int count) {
    return '$agent: $rating ★ em $count avaliações';
  }

  @override
  String agentNoRating(String agent) {
    return '$agent: sem nota de avaliações';
  }

  @override
  String areaMedian(String price) {
    return 'Mediana para este tamanho: $price';
  }

  @override
  String get perksFoundTitle => 'Extras encontrados';

  @override
  String get noPerksFound => 'Nenhum extra detectado na descrição.';

  @override
  String get descriptionTitle => 'Descrição';

  @override
  String get filtersTitle => 'Filtros de busca';

  @override
  String get commuteTarget => 'Deslocamento até';

  @override
  String get commuteTargetHelper => 'ex.: Grand Canal Dock. Padrão: O\'Connell Bridge.';

  @override
  String get minRent => 'Aluguel mín. (€/mês)';

  @override
  String get maxRent => 'Aluguel máx. (€/mês)';

  @override
  String get minBeds => 'Quartos mín.';

  @override
  String get maxBeds => 'Quartos máx.';

  @override
  String get invalidNumber => 'Digite um número inteiro';

  @override
  String get minAboveMax => 'Não pode ser maior que o máximo';

  @override
  String get propertyType => 'Tipo de imóvel';

  @override
  String get propertyAny => 'Qualquer';

  @override
  String get propertyApartment => 'Apartamento';

  @override
  String get propertyHouse => 'Casa';

  @override
  String get mustHaveTitle => 'Obrigatório';

  @override
  String get weightsTitle => 'O que importa mais';

  @override
  String get weightsHelp => 'Os pesos são relativos; não precisam somar 100%.';

  @override
  String get advancedTitle => 'Avançado';

  @override
  String pagesToScrape(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas para ler',
      one: '1 página para ler',
    );
    return '$_temp0';
  }

  @override
  String get pagesHelp => '20 anúncios por página. Mais páginas melhoram as medianas, mas demoram mais.';

  @override
  String get readFullListings => 'Ler anúncios completos';

  @override
  String get readFullListingsHelp => 'Necessário para detectar extras. Mais lento.';

  @override
  String get scoreTransit => 'Pontuar transporte público';

  @override
  String get scoreTransitHelp => 'Conta paradas de Luas, DART e ônibus via OpenStreetMap.';

  @override
  String get perkParking => 'Vaga de garagem';

  @override
  String get perkBalcony => 'Varanda';

  @override
  String get perkGarden => 'Jardim';

  @override
  String get perkFurnished => 'Mobiliado';

  @override
  String get perkDishwasher => 'Lava-louças';

  @override
  String get perkWashingMachine => 'Máquina de lavar';

  @override
  String get perkDryer => 'Secadora';

  @override
  String get perkEnsuite => 'Suíte';

  @override
  String get perkGym => 'Academia';

  @override
  String get perkConcierge => 'Portaria';

  @override
  String get perkLift => 'Elevador';

  @override
  String get perkBikeStorage => 'Bicicletário';

  @override
  String get perkStorage => 'Depósito';

  @override
  String get perkPetsAllowed => 'Aceita pets';

  @override
  String get perkBillsIncluded => 'Contas incluídas';

  @override
  String get perkWifiIncluded => 'Wi-Fi incluído';

  @override
  String get jobsTitle => 'Empregos na Irlanda';

  @override
  String get jobsIdle => 'Busque vagas na Irlanda no LinkedIn.';

  @override
  String get jobsStartSearch => 'Começar uma busca';

  @override
  String get jobsLoading => 'Buscando vagas…';

  @override
  String get jobsEmpty => 'Nenhuma vaga encontrada. Tente menos filtros ou busque nos outros sites acima.';

  @override
  String jobsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vagas, mais recentes primeiro',
      one: '1 vaga, mais recentes primeiro',
      zero: 'Nenhuma vaga',
    );
    return '$_temp0';
  }

  @override
  String get sourcesTitle => 'Fontes';

  @override
  String get searchElsewhere => 'Buscar em outros sites';

  @override
  String searchOn(String site) {
    return 'Buscar no $site';
  }

  @override
  String sourceStatus(String source, String status) {
    return '$source: $status';
  }

  @override
  String get jobKeywords => 'Palavras-chave (obrigatório)';

  @override
  String get jobKeywordsHelper => 'ex.: python backend';

  @override
  String get jobKeywordsRequired => 'Digite palavras-chave para buscar';

  @override
  String get jobLocation => 'Local';

  @override
  String get workplaceTitle => 'Modelo de trabalho';

  @override
  String get workplaceOnsite => 'Presencial';

  @override
  String get workplaceRemote => 'Remoto';

  @override
  String get workplaceHybrid => 'Híbrido';

  @override
  String get postedTitle => 'Publicada';

  @override
  String get postedAny => 'Qualquer data';

  @override
  String get postedDay => 'Últimas 24 horas';

  @override
  String get postedWeek => 'Última semana';

  @override
  String get postedMonth => 'Último mês';

  @override
  String get experienceTitle => 'Experiência';

  @override
  String get experienceInternship => 'Estágio';

  @override
  String get experienceEntry => 'Júnior';

  @override
  String get experienceAssociate => 'Associado';

  @override
  String get experienceMidSenior => 'Pleno/Sênior';

  @override
  String get experienceDirector => 'Diretor';

  @override
  String get experienceExecutive => 'Executivo';

  @override
  String get jobTypeTitle => 'Tipo de vaga';

  @override
  String get jobTypeFullTime => 'Tempo integral';

  @override
  String get jobTypePartTime => 'Meio período';

  @override
  String get jobTypeContract => 'Contrato';

  @override
  String get jobTypeTemporary => 'Temporário';

  @override
  String get jobTypeInternship => 'Estágio';

  @override
  String get salaryMin => 'Salário mín. (€/ano)';

  @override
  String get radiusKm => 'Raio (km)';

  @override
  String get excludeWords => 'Excluir palavras do título';

  @override
  String get excludeWordsHelper => 'Separadas por vírgula, ex.: lead, principal';

  @override
  String jobPostedOn(String date) {
    return 'Publicada em $date';
  }

  @override
  String get openJob => 'Mostra os detalhes da vaga';

  @override
  String get themeTooltip => 'Aparência';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get navNews => 'Notícias';

  @override
  String get navPlaces => 'Lugares';

  @override
  String get newsTitle => 'Notícias da Irlanda';

  @override
  String get newsScopeLabel => 'Região';

  @override
  String get newsScopeIreland => 'Toda a Irlanda';

  @override
  String get newsScopeDublin => 'Dublin';

  @override
  String get newsFilterLabel => 'Filtrar manchetes';

  @override
  String get newsClearFilter => 'Limpar filtro';

  @override
  String get newsRefresh => 'Atualizar';

  @override
  String get newsLoading => 'Carregando as últimas manchetes…';

  @override
  String newsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notícias, mais recentes primeiro',
      one: '1 notícia, mais recentes primeiro',
      zero: 'Nenhuma notícia',
    );
    return '$_temp0';
  }

  @override
  String get newsEmpty => 'Nenhuma notícia encontrada. Tente outro filtro ou região.';

  @override
  String newsMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Há $count min',
      one: 'Há 1 min',
      zero: 'Agora mesmo',
    );
    return '$_temp0';
  }

  @override
  String newsHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Há $count horas', one: 'Há 1 hora');
    return '$_temp0';
  }

  @override
  String get newsOpenStory => 'Abre a notícia completa no navegador';

  @override
  String get placesTitle => 'Lugares para visitar';

  @override
  String get placesRegionLabel => 'Região';

  @override
  String get placesRegionDublin => 'Dublin';

  @override
  String get placesRegionIreland => 'Toda a Irlanda';

  @override
  String get placesCategoryLabel => 'Categoria';

  @override
  String get placesCategoryAll => 'Todos';

  @override
  String get placesCategoryHistory => 'História';

  @override
  String get placesCategoryMuseum => 'Museus';

  @override
  String get placesCategoryNature => 'Natureza';

  @override
  String get placesCategoryLandmark => 'Pontos turísticos';

  @override
  String get placesCategoryExperience => 'Experiências';

  @override
  String get placesLoading => 'Buscando os melhores lugares…';

  @override
  String placesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares, mais famosos primeiro',
      one: '1 lugar, mais famosos primeiro',
      zero: 'Nenhum lugar',
    );
    return '$_temp0';
  }

  @override
  String get placesEmpty => 'Ainda não há lugares nesta categoria.';

  @override
  String placesDistance(String km) {
    return 'A $km km do centro';
  }

  @override
  String placesLanguages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na Wikipédia em $count idiomas',
      one: 'Na Wikipédia em 1 idioma',
    );
    return '$_temp0';
  }

  @override
  String get placesReadMore => 'Saiba mais';

  @override
  String placesReadMoreAbout(String name) {
    return 'Saiba mais sobre $name na Wikipédia';
  }

  @override
  String get placesMap => 'Mapa';

  @override
  String placesMapOf(String name) {
    return 'Mostrar $name no mapa';
  }

  @override
  String get placesAttribution =>
      'Ordenados por quantas edições da Wikipédia cobrem cada lugar. Resumos e fotos da Wikipédia (CC BY-SA).';

  @override
  String get placesShowAll => 'Mostrar todas as categorias';

  @override
  String get navHome => 'Início';

  @override
  String get homeGreetingMorning => 'Bom dia';

  @override
  String get homeGreetingAfternoon => 'Boa tarde';

  @override
  String get homeGreetingEvening => 'Boa noite';

  @override
  String get homeSubtitle => 'Veja o que está acontecendo em Dublin hoje.';

  @override
  String get homeTopRentals => 'Melhores aluguéis';

  @override
  String get homeLatestNews => 'Últimas notícias';

  @override
  String get homeFindJob => 'Encontre seu próximo emprego';

  @override
  String get homeFindJobHint => 'Pesquise em vários sites de vagas da Irlanda de uma vez.';

  @override
  String get homeJobExample => 'ex.: desenvolvedor Flutter';

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String homeSeeAllSection(String section) {
    return 'Ver tudo: $section';
  }

  @override
  String get homeSectionError => 'Não foi possível carregar esta seção.';

  @override
  String get homeSectionEmpty => 'Nada aqui ainda.';

  @override
  String get jobDetailLoading => 'Carregando detalhes da vaga…';

  @override
  String get jobRequirementsTitle => 'Requisitos';

  @override
  String get jobResponsibilitiesTitle => 'Responsabilidades';

  @override
  String get previousPhoto => 'Foto anterior';

  @override
  String get nextPhoto => 'Próxima foto';

  @override
  String openOnSite(String site) {
    return 'Abrir no $site';
  }

  @override
  String jobSeniority(String value) {
    return 'Senioridade: $value';
  }

  @override
  String jobEmploymentType(String value) {
    return 'Tipo de contrato: $value';
  }

  @override
  String jobFunction(String value) {
    return 'Função: $value';
  }

  @override
  String jobIndustries(String value) {
    return 'Setor: $value';
  }

  @override
  String listingPhotoOf(int index, int count, String address) {
    return 'Foto $index de $count de $address';
  }
}
