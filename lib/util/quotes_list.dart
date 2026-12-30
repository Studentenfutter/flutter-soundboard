import 'quote.dart';
import 'quote_source.dart';

// Soundfile, Buttontext, Referenz, Imagename

// Die Lautarten sind so benannt, wie das Tierstimmenarchiv die Aufnahmen beschreibt (Quellen: siehe README)
const Quote WEISSHANDGIBBON = Quote.withVariants(
  'Weisshandgibbon',
  SRC_QUIZ,
  'Weisshandgibbon Affe',
  'Weisshandgibbon',
  [
    Quote.variant(
      '17_Weisshandgibbon',
      'Gesang der Weibchen',
      SRC_QUIZ,
      'Weisshandgibbon',
      'Eine Mutter und ihre erwachsene Tochter singen gleichzeitig.',
    ),
    Quote.variant(
      'Weisshandgibbon_Strophen',
      'Strophen des Männchens',
      SRC_QUIZ,
      'Weisshandgibbon',
      'Rufe und Gesangsstrophen eines einzelnen Männchens.',
    ),
    Quote.variant(
      'Weisshandgibbon_Duett',
      'Duett',
      SRC_QUIZ,
      'Weisshandgibbon',
      'Paarrufe: Männchen und Weibchen singen gemeinsam.',
    ),
  ],
);

const Quote GORILLA = Quote.withVariants('Gorilla', SRC_QUIZ, 'Gorilla Affe', 'Gorilla', [
  Quote.variant(
    '8_Gorilla',
    'Brusttrommeln',
    SRC_QUIZ,
    'Gorilla',
    'Imponierverhalten: Der Gorilla trommelt mit den Händen auf seine Brust.',
  ),
  Quote.variant(
    'Gorilla_Weibchen',
    'Kontaktlaute',
    SRC_QUIZ,
    'Gorilla',
    'Laute zweier Weibchen gegenüber einer vertrauten Person.',
  ),
  Quote.variant(
    'Gorilla_Kontaktsuche',
    'Kontaktsuche eines Jungtiers',
    SRC_QUIZ,
    'Gorilla',
    'Ein etwa drei Jahre altes Männchen möchte zu einer vertrauten Person.',
  ),
  Quote.variant(
    'Gorilla_Lachen',
    'Lachen',
    SRC_QUIZ,
    'Gorilla',
    'Rhythmische Laute eines Weibchens beim Körperkontakt mit einer vertrauten Person.',
  ),
  Quote.variant(
    'Gorilla_Weinen',
    'Weinen',
    SRC_QUIZ,
    'Gorilla',
    'Ein zweijähriges Weibchen weint, weil es in den Käfig soll.',
  ),
]);

const Quote BONOBO = Quote.withVariants('Bonobo', SRC_QUIZ, 'Bonobo Affe', 'Bonobo', [
  Quote.variant('Bonobo', 'Rufe', SRC_QUIZ, 'Bonobo', 'Rufe in der Außenanlage, überwiegend vom Männchen Santi.'),
  Quote.variant(
    'Bonobo_Kreischen',
    'Kreischen',
    SRC_QUIZ,
    'Bonobo',
    'Lautes Kreischen beim Streit zweier Männchen ums Futter.',
  ),
  Quote.variant(
    'Bonobo_Spiel',
    'Spiellaute',
    SRC_QUIZ,
    'Bonobo',
    'Rhythmische Laute eines fast erwachsenen Bonobos beim Spielen.',
  ),
]);

const Quote LOEWENAEFFCHEN = Quote.withVariants('Löwenäffchen', SRC_QUIZ, 'Löwenäffchen', 'loewenaeffchen', [
  Quote.variant(
    '12_Loewenaeffchen',
    'Gruppenlaute',
    SRC_QUIZ,
    'loewenaeffchen',
    'Drei Tiere reagieren auf einen Beobachter.',
  ),
  Quote.variant(
    'Loewenaeffchen_Reaktion',
    'Reaktion auf Handbewegungen',
    SRC_QUIZ,
    'loewenaeffchen',
    'Laute eines Paares, ausgelöst durch Handbewegungen vor dem Käfig.',
  ),
]);

const Quote ROTER_VARI = Quote.withVariants('Roter Vari', SRC_QUIZ, 'Vari Affe', 'roter_vari', [
  Quote.variant(
    'roter_vari',
    'Reaktion auf Lärm',
    SRC_QUIZ,
    'roter_vari',
    'Rufe der Gruppe, nachdem ein Eimer hart abgestellt wurde.',
  ),
  Quote.variant(
    'Roter_Vari_Gruppenrufe',
    'Gruppenrufe',
    SRC_QUIZ,
    'roter_vari',
    'Erst ruft ein Tier, dann rufen drei gemeinsam.',
  ),
]);

const Quote SCHWARZWEISSER_VARI = Quote.withVariants(
  'Schwarzweisser Vari',
  SRC_QUIZ,
  'Vari Affe',
  'Schwarzweisser_Vari',
  [
    Quote.variant(
      '14_Schwarzweisser_Vari',
      'Rufe',
      SRC_QUIZ,
      'Schwarzweisser_Vari',
      'Die Lautart ist nicht näher bestimmt.',
    ),
    Quote.variant(
      'Schwarzweisser_Vari_Paarrufe',
      'Paarrufe',
      SRC_QUIZ,
      'Schwarzweisser_Vari',
      'Zwei Tiere rufen gemeinsam.',
    ),
    Quote.variant(
      'Schwarzweisser_Vari_Gruppenrufe',
      'Gruppenrufe',
      SRC_QUIZ,
      'Schwarzweisser_Vari',
      'Sechs Tiere rufen gemeinsam.',
    ),
  ],
);

// Lautarten nach https://www.orangutan.de/aktuelles/wie-sprechen-orang-utans-miteinander/
// Nur Lautarten, denen eine Aufnahme sicher zugeordnet werden kann (Quellen: siehe README)
const Quote ORANG_UTAN = Quote.withVariants('Orang-Utan', SRC_QUIZ, 'Orang Utan Affe', 'Orang_Utan', [
  Quote.variant(
    'Orang_Utan_Long_Call',
    'Long Call',
    SRC_QUIZ,
    'Orang_Utan',
    'Kilometerweit hörbarer Ruf erwachsener Männchen. Er steckt das Revier ab, lockt Weibchen an und hält '
        'Konkurrenten fern.',
  ),
  Quote.variant(
    'Orang_Utan_Schreien',
    'Schreien und Weinen',
    SRC_QUIZ,
    'Orang_Utan',
    'Fast nur von Jungtieren zu hören. Es bedeutet, dass das Baby Hunger hat, beunruhigt ist oder sich fürchtet.',
  ),
  Quote.variant(
    'Orang_Utan_Grollen',
    'Grollen',
    SRC_QUIZ,
    'Orang_Utan',
    'Leises, tiefes Knattern wie von einem startenden Motor, nur aus der Nähe zu hören. Männchen beginnen damit oft '
        'ihren Long Call.',
  ),
  // Laut Archiv nur "Lippengeräusche": nicht als Kussgeräusch aus dem Artikel gesichert
  Quote.variant(
    'Orang_Utan_Lippengeraeusche',
    'Lippengeräusche',
    SRC_QUIZ,
    'Orang_Utan',
    'Mit den Lippen erzeugte Laute, hier vom Weibchen Bini.',
  ),
]);

const List<Quote> ALL_QUOTES = [
  WEISSHANDGIBBON,
  GORILLA,
  Quote('2_Bruellaffe', 'Brüllaffe', SRC_QUIZ, 'affe', 'Bruellaffe'),
  BONOBO,
  LOEWENAEFFCHEN,
  ROTER_VARI,
  SCHWARZWEISSER_VARI,
  ORANG_UTAN,
  Quote('Haushuhn_Hahn', 'Hahn', SRC_QUIZ, 'Hahn', 'Hahn'),
  Quote('Haushuhn_Henne', 'Henne', SRC_QUIZ, 'Henne', 'Henne'),
  Quote('Hausziege', 'Hausziege', SRC_QUIZ, 'Ziege', 'Ziege'),
  Quote('Schaf_Herde', 'Schafsherde', SRC_QUIZ, 'Schaf', 'Schaf_Herde'),
  Quote('Schwein', 'Hausschwein', SRC_QUIZ, 'Schwein', 'Schwein'),
  Quote('Rotte', 'Schweineherde (Rotte)', SRC_QUIZ, 'Schwein', 'Rotte'),
  Quote('Skudde', 'Schaf (Ostpreußische Skudde)', SRC_QUIZ, 'Schaf', 'Skudde'),
  Quote('Kuh', 'Kuh', SRC_QUIZ, 'Kuh', 'Kuh'),
  Quote('6_Gepard_Maennchen', 'Gepard ♂', SRC_QUIZ, 'Gepard', 'Gepard'),
  Quote('15_Tiger_Sibirischer', 'Sibirischer Tiger', SRC_QUIZ, 'Tiger', 'Tiger_Sibirischer'),
  Quote('10_Indischer_Loewe', 'Indischer Löwe ♂', SRC_QUIZ, 'Löwe', 'Indischer_Loewe'),
  Quote('11_Leopard_Persischer', 'Persischer Leopard', SRC_QUIZ, 'Leopard', 'Leopard_Persischer'),
  Quote('3_Dolchstichtaube', 'Dolchstichtaube', SRC_QUIZ, 'taube', 'dolchstichtaube'),
  Quote('4_Flusspferd', 'Flusspferd', SRC_QUIZ, 'Flusspferd', 'Flusspferd'),
  Quote('5_Geierperlhuhn', 'Geierperlhuhn', SRC_QUIZ, '5_Geierperlhuhn', 'Geierperlhuhn'),
  Quote('7_Hausschaf', 'Hausschaf', SRC_QUIZ, 'schaf', 'Hausschaf'),
  Quote('9_Humboldtpinguin', 'Humboldtpinguin', SRC_QUIZ, 'pinguin', 'Humboldtpinguin'),
  Quote('13_Nashorn', 'Nashorn', SRC_QUIZ, '13_Nashorn', 'Nashorn'),
  Quote('16_Uhu', 'Uhu', SRC_QUIZ, 'Uhu', 'Uhu'),
  Quote('Erdmaennchen', 'Erdmännchen', SRC_QUIZ, 'Erdmännchen Surikate', 'Erdmaennchen'),
];

const List<Quote> AFFEN = [
  WEISSHANDGIBBON,
  GORILLA,
  Quote('2_Bruellaffe', 'Brüllaffe', SRC_QUIZ, 'affe', 'Bruellaffe'),
  BONOBO,
  LOEWENAEFFCHEN,
  ROTER_VARI,
  SCHWARZWEISSER_VARI,
  ORANG_UTAN,
];

const List<Quote> CLEMENSHOF = [
  Quote('Haushuhn_Hahn', 'Hahn', SRC_QUIZ, 'Hahn', 'Hahn'),
  Quote('Haushuhn_Henne', 'Henne', SRC_QUIZ, 'Henne', 'Henne'),
  Quote('Hausziege', 'Hausziege', SRC_QUIZ, 'Ziege', 'Ziege'),
  Quote('Schaf_Herde', 'Schafsherde', SRC_QUIZ, 'Schaf', 'Schaf_Herde'),
  Quote('Schwein', 'Hausschwein', SRC_QUIZ, 'Schwein', 'Schwein'),
  Quote('Rotte', 'Schweineherde (Rotte)', SRC_QUIZ, 'Schwein', 'Rotte'),
  Quote('Skudde', 'Schaf (Ostpreußische Skudde)', SRC_QUIZ, 'Schaf', 'Skudde'),
  Quote('Kuh', 'Kuh', SRC_QUIZ, 'Kuh', 'Kuh'),
];

const List<Quote> KATZEN = [
  Quote('6_Gepard_Maennchen', 'Gepard ♂', SRC_QUIZ, 'Gepard', 'Gepard'),
  Quote('15_Tiger_Sibirischer', 'Sibirischer Tiger', SRC_QUIZ, 'Tiger', 'Tiger_Sibirischer'),
  Quote('10_Indischer_Loewe', 'Indischer Löwe ♂', SRC_QUIZ, 'Löwe', 'Indischer_Loewe'),
  Quote('11_Leopard_Persischer', 'Persischer Leopard', SRC_QUIZ, 'Leopard', 'Leopard_Persischer'),
];

// Soundfile, Buttontext, Referenz, Imagename
const List<Quote> QUIZ = [
  Quote('2_Bruellaffe', 'Brüllaffe', SRC_QUIZ, 'affe', 'Bruellaffe'),
  Quote('3_Dolchstichtaube', 'Dolchstichtaube', SRC_QUIZ, 'taube', 'dolchstichtaube'),
  Quote('4_Flusspferd', 'Flusspferd', SRC_QUIZ, 'Flusspferd', 'Flusspferd'),
  Quote('5_Geierperlhuhn', 'Geierperlhuhn', SRC_QUIZ, '5_Geierperlhuhn', 'Geierperlhuhn'),
  Quote('6_Gepard_Maennchen', 'Gepard ♂', SRC_QUIZ, 'Gepard', 'Gepard'),
  Quote('7_Hausschaf', 'Hausschaf', SRC_QUIZ, 'schaf', 'Hausschaf'),
  GORILLA,
  Quote('9_Humboldtpinguin', 'Humboldtpinguin', SRC_QUIZ, 'pinguin', 'Humboldtpinguin'),
  Quote('10_Indischer_Loewe', 'Indischer Löwe ♂', SRC_QUIZ, 'Löwe', 'Indischer_Loewe'),
  Quote('11_Leopard_Persischer', 'Persischer Leopard', SRC_QUIZ, 'Leopard', 'Leopard_Persischer'),
  LOEWENAEFFCHEN,
  Quote('13_Nashorn', 'Nashorn', SRC_QUIZ, '13_Nashorn', 'Nashorn'),
  SCHWARZWEISSER_VARI,
  Quote('15_Tiger_Sibirischer', 'Sibirischer Tiger', SRC_QUIZ, 'Tiger', 'Tiger_Sibirischer'),
  Quote('16_Uhu', 'Uhu', SRC_QUIZ, 'Uhu', 'Uhu'),
  WEISSHANDGIBBON,
];
