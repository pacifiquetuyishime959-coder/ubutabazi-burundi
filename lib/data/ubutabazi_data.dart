class FirstAidGuide {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const FirstAidGuide({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class EmergencyAlert {
  final String refId;
  final String type;
  final String location;
  final String victimsInfo;
  final String statusFr;
  final String statusRn;
  final String note;
  final String date;

  const EmergencyAlert({
    required this.refId,
    required this.type,
    required this.location,
    required this.victimsInfo,
    required this.statusFr,
    required this.statusRn,
    required this.note,
    required this.date,
  });
}

class EmergencyContact {
  final String number;
  final String labelFr;
  final String labelRn;
  final String noteFr;
  final String noteRn;

  const EmergencyContact({
    required this.number,
    required this.labelFr,
    required this.labelRn,
    required this.noteFr,
    required this.noteRn,
  });
}

const List<FirstAidGuide> firstAidGuidesList = [
  FirstAidGuide(
    id: 'FA1',
    icon: '🚗',
    titleFr: 'Accident de circulation',
    titleRn: 'Isanganya ry’ibarabara',
    stepsFr: [
      'Se protéger et vérifier que le lieu est sûr (éviter un second accident).',
      'Appeler les secours et communiquer la localisation précise.',
      'Ne pas déplacer une victime sauf danger immédiat.',
      'Ne pas retirer le casque d’un motocycliste accidenté.',
      'Ne pas donner à boire ou à manger à une personne gravement blessée.',
    ],
    stepsRn: [
      'Banza wikingire kandi wirinde ko haba irindi sanganya.',
      'Hamagara ubutabazi umenyeshe aho biri neza.',
      'Ntukimure uwakomeretse kiretse hari akaga kihuta.',
      'Ntukure kaskete ku muntu yakomerekeye kuri ipikipiki.',
      'Ntuhe amazi canke ibifungurwa uwakomeretse cane.',
    ],
  ),
  FirstAidGuide(
    id: 'FA2',
    icon: '🌊',
    titleFr: 'Noyade',
    titleRn: 'Kurohama mu mazi',
    stepsFr: [
      'Ne pas se jeter dans l’eau sans compétences de sauvetage.',
      'Alerter immédiatement les secours.',
      'Tendre un objet ou lancer un dispositif flottant depuis un endroit sûr.',
      'Une fois sortie de l’eau par une personne compétente, vérifier sa respiration.',
      'Protéger la victime contre le froid et attendre les secours.',
    ],
    stepsRn: [
      'Ntukirohe mu mazi utafise ubumenyi bwo kurokora.',
      'Hamagara ubutabazi ubwo nyene.',
      'Rondera ikintu urereza uri ahantu hatekaniwe.',
      'Uwamaze gukura umuntu mu mazi araba ko ariko arahema.',
      'Mukingire imbeho urindire abaganga.',
    ],
  ),
  FirstAidGuide(
    id: 'FA3',
    icon: '🔥',
    titleFr: 'Incendie',
    titleRn: 'Umuriro / Isanganya ry’umuriro',
    stepsFr: [
      'Donner rapidement l’alerte et évacuer sans se mettre en danger.',
      'Ne pas entrer dans un bâtiment rempli de fumée.',
      'Ne pas retourner chercher des objets personnels.',
      'Rejoindre un lieu sûr et appeler les secours / pompiers.',
    ],
    stepsRn: [
      'Tanga induru uhunge udashize ubuzima mu kaga.',
      'Ntukinjire mu nzu yuzuye umwotsi.',
      'Ntukigarukire kurondera ibintu.',
      'Ja ahantu hatekaniwe uhamagare ubutabazi.',
    ],
  ),
  FirstAidGuide(
    id: 'FA4',
    icon: '🩹',
    titleFr: 'Brûlure',
    titleRn: 'Gusha',
    stepsFr: [
      'Éloigner la personne de la source de chaleur si possible sans danger.',
      'Refroidir la brûlure avec de l’eau courante fraîche pendant environ 20 minutes.',
      'Ne pas appliquer de beurre, d’huile ou de dentifrice.',
      'Ne pas percer les cloques. Couvrir avec une protection propre.',
    ],
    stepsRn: [
      'Mukure hafi y’umuriro uri mu mutekano.',
      'Sukako amazi afutse mu kiringo c’iminota 20.',
      'Ntukisige amavuta, umugati canke umuti w’amenyo.',
      'Ntukobore amabavu. Pfundikiza igitambara gisukuye.',
    ],
  ),
  FirstAidGuide(
    id: 'FA5',
    icon: '🩸',
    titleFr: 'Hémorragie importante',
    titleRn: 'Kuva amaraso menshi',
    stepsFr: [
      'Appeler les secours immédiatement.',
      'Protéger ses mains si possible avec des gants ou un tissu propre.',
      'Exercer une pression directe et ferme sur la plaie.',
      'Ne pas retirer un objet profondément planté dans une plaie.',
    ],
    stepsRn: [
      'Hamagara ubutabazi vuba.',
      'Kingira amaboko ukoresheje uturanda canke igitambara gisukuye.',
      'Fyonda neza ku gikomere kugira amaraso ahagarare.',
      'Ntukure ikintu cinjiye cane mu gikomere.',
    ],
  ),
  FirstAidGuide(
    id: 'FA6',
    icon: '😵',
    titleFr: 'Perte de connaissance',
    titleRn: 'Kuzimira / Gucika umutima',
    stepsFr: [
      'Vérifier que le lieu est sûr et voir si la personne répond.',
      'Appeler les secours et vérifier sa respiration.',
      'Si elle ne respire pas normalement, débuter la RCP si vous êtes formé.',
      'Surveiller sa respiration jusqu’à l’arrivée des secours.',
    ],
    stepsRn: [
      'Raba ko ahantu hatekaniwe kandi uhamagare uwurwaye.',
      'Hamagara ubutabazi urabe ko ariko arahema.',
      'Niba adahema neza, tangura ubutabazi bw’ibanze niba wabwize.',
      'Guma umukurikirana gushika abaganga bashitse.',
    ],
  ),
];

const List<EmergencyAlert> initialEmergencyAlerts = [
  EmergencyAlert(
    refId: 'UB-2026-001',
    type: 'Accident de circulation',
    location: 'Près du marché de Kinama, Bujumbura (Démo)',
    victimsInfo: '2 personnes concernées',
    statusFr: 'En cours de vérification',
    statusRn: 'Biriko birasuzumwa',
    note: 'Alerte de démonstration : collision légère moto/voiture.',
    date: '17 déc. 2026',
  ),
  EmergencyAlert(
    refId: 'UB-2026-002',
    type: 'Brûlure / Urgence',
    location: 'Zone pilote Bujumbura (Démo)',
    victimsInfo: '1 personne concernée',
    statusFr: 'Transmis à un service compétent',
    statusRn: 'Vyarungitswe ku batabazi',
    note: 'Alerte fictive pour tester le suivi des interventions.',
    date: '16 déc. 2026',
  ),
];

const List<EmergencyContact> emergencyContactsList = [
  EmergencyContact(
    number: '109',
    labelFr: 'Croix-Rouge du Burundi',
    labelRn: 'Croix-Rouge y’Uburundi',
    noteFr: 'Répertorié par l’ARCT — à vérifier localement selon votre zone.',
    noteRn: 'Inomero ya Croix-Rouge — isuzume aho uri.',
  ),
  EmergencyContact(
    number: '112',
    labelFr: 'Numéro général d’urgence',
    labelRn: 'Inomero rusangi y’ubutabazi',
    noteFr: 'À confirmer sur votre réseau téléphonique.',
    noteRn: 'Emeza ko ikora ku murongo wawe.',
  ),
];
