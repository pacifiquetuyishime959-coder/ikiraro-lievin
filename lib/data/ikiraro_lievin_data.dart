class LievinDialogueTopic {
  final String id;
  final String titleFr;
  final String titleRn;
  final String questionFr;
  final String questionRn;
  final int votes;

  const LievinDialogueTopic({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.questionFr,
    required this.questionRn,
    required this.votes,
  });
}

class SkillSwapItem {
  final String id;
  final String type; // ELDER_TEACH ou YOUTH_TEACH
  final String skillFr;
  final String skillRn;
  final String detailFr;
  final String detailRn;
  final String zone;

  const SkillSwapItem({
    required this.id,
    required this.type,
    required this.skillFr,
    required this.skillRn,
    required this.detailFr,
    required this.detailRn,
    required this.zone,
  });
}

class HeritageStory {
  final String id;
  final String categoryFr;
  final String categoryRn;
  final String titleFr;
  final String titleRn;
  final String contentFr;
  final String contentRn;
  final String consentNote;

  const HeritageStory({
    required this.id,
    required this.categoryFr,
    required this.categoryRn,
    required this.titleFr,
    required this.titleRn,
    required this.contentFr,
    required this.contentRn,
    required this.consentNote,
  });
}

class CommunityMeeting {
  final String id;
  final String titleFr;
  final String titleRn;
  final String date;
  final String location;
  final String descriptionFr;
  final String descriptionRn;

  const CommunityMeeting({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.date,
    required this.location,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

const List<LievinDialogueTopic> lievinTopicsList = [
  LievinDialogueTopic(
    id: 'LT1',
    titleFr: 'Ce qui a changé dans nos relations',
    titleRn: 'Ivyahindutse mu migenderanire yacu',
    questionFr: 'Selon vous, qu’est-ce qui a le plus changé entre les jeunes et les personnes âgées ?',
    questionRn: 'Nkuko uvyibaza, ni iki cahindutse cane hagati y’urwaruka n’abakuze ?',
    votes: 32,
  ),
  LievinDialogueTopic(
    id: 'LT2',
    titleFr: 'Respect familial et écoute',
    titleRn: 'Icubahiro no gutega amatwi mu muryango',
    questionFr: 'Comment exprimer un désaccord tout en gardant le respect mutuel ?',
    questionRn: 'Wovuga gute ico utemera ariko ukaguma wubaha uwundi ?',
    votes: 27,
  ),
  LievinDialogueTopic(
    id: 'LT3',
    titleFr: 'Smartphones et dialogue',
    titleRn: 'Amaterefone n’ikiyago',
    questionFr: 'Comment utiliser les nouvelles technologies sans perdre le temps de discussion en famille ?',
    questionRn: 'Twokoresha gute ubuhinga bwa none tudakuyeho umwanya w’ikiyago mu muryango ?',
    votes: 41,
  ),
];

const List<SkillSwapItem> initialSkillSwaps = [
  SkillSwapItem(
    id: 'SS1',
    type: 'ELDER_TEACH',
    skillFr: 'Agriculture traditionnelle & conseils',
    skillRn: 'Uburimyi bwa kera n’impanuro',
    detailFr: 'Je souhaite transmettre aux jeunes des techniques traditionnelles de culture et de gestion familiale.',
    detailRn: 'Ndashaka kwigisha urwaruka ubuhinga bwo kurima n’ubwenge bwo mu muryango.',
    zone: 'Bujumbura',
  ),
  SkillSwapItem(
    id: 'SS2',
    type: 'YOUTH_TEACH',
    skillFr: 'Utiliser WhatsApp et les appels vidéo',
    skillRn: 'Gukoresha WhatsApp n’amajwi',
    detailFr: 'Je peux aider les personnes âgées à envoyer un message vocal et reconnaître les arnaques numériques.',
    detailRn: 'Ndashobora gufasha abakuze kurungika ijwi no kwirinda uburiganya kuri terefone.',
    zone: 'Bujumbura',
  ),
  SkillSwapItem(
    id: 'SS3',
    type: 'ELDER_TEACH',
    skillFr: 'Médiation et résolution des conflits',
    skillRn: 'Gutorera inyishu amatati mu mahoro',
    detailFr: 'Partage d’expériences sur l’écoute et la réconciliation entre voisins.',
    detailRn: 'Gutanga impanuro ku kuntu ababanyi basubiza hamwe.',
    zone: 'Bujumbura',
  ),
];

const List<HeritageStory> initialHeritageStories = [
  HeritageStory(
    id: 'HS1',
    categoryFr: 'Vie d’autrefois',
    categoryRn: 'Ubuzima bwa kera',
    titleFr: 'Communiquer avant les téléphones',
    titleRn: 'Kumenyeshanya amakuru imbere y’amaterefone',
    contentFr: 'Les familles envoyaient un voisin ou rendaient directement visite. Ce temps de marche et de rencontre renforçait la solidarité.',
    contentRn: 'Imiryango yatumaga umubanyi canke ikagendera uwundi. Ivyo vyakomeza urukundo n’ubumwe.',
    consentNote: 'Témoignage recueilli avec consentement.',
  ),
  HeritageStory(
    id: 'HS2',
    categoryFr: 'Message aux futures générations',
    categoryRn: 'Ubutumwa ku bazovuka',
    titleFr: 'La force de la patience',
    titleRn: 'Ububasha bwo kwihangana',
    contentFr: 'Écoutez les conseils des anciens et partagez vos idées nouvelles avec respect : les deux générations ont besoin l’une de l’autre.',
    contentRn: 'Umva impanuro z’abakuze kandi usangire ivyiyumviro bishasha mu cubahiro.',
    consentNote: 'Public avec autorisation.',
  ),
];

const List<CommunityMeeting> communityMeetingsList = [
  CommunityMeeting(
    id: 'CM1',
    titleFr: 'Défi : Une histoire de famille',
    titleRn: 'Igikorwa : Inkuru y’umuryango',
    date: 'Samedi 19 déc. 2026',
    location: 'Bujumbura — Centre communautaire',
    descriptionFr: 'Un jeune interviewe une personne âgée pour enregistrer un souvenir important (avec consentement).',
    descriptionRn: 'Umunywaruka abaza umukuze inkuru y’umuryango kugira iyibungabungwe.',
  ),
  CommunityMeeting(
    id: 'CM2',
    titleFr: 'Journée sans jugement & numérique',
    titleRn: 'Umunsi w’ikiyago n’ubuhinga bwa none',
    date: 'Samedi 26 déc. 2026',
    location: 'Bujumbura — Espace associatif',
    descriptionFr: 'Dialogue respectueux suivi d’un atelier pratique smartphone pour les aînés sans téléphone.',
    descriptionRn: 'Ikiyago c’icubahiro gikurikirwa n’inyigisho za terefone ku bakuze.',
  ),
];
