class Character {
  final int id;
  final String name;
  final String country;
  final int age;
  final String description;
  final String imagePath;

  Character({
    required this.id,
    required this.name,
    required this.country,
    required this.age,
    required this.description,
    required this.imagePath,
  });
}

// Lista de personajes 
final List<Character> characters = [
  Character(
    id: 1,
    name: 'Aliriel',
    country: 'Reino Mágico',
    age: 10000,
    description:
        'Aliriel es una guerrera legendaria del Reino Mágico. Conocida por su valentía y sabiduría, ha liderado a su pueblo a través de innumerables batallas. Su dominio de la magia antigua y sus habilidades de combate la hacen una de las más respetadas del Reino Mágico.',
    imagePath: 'assets/Aliriel.jpg',
  ),
  Character(
    id: 2,
    name: 'Jack',
    country: 'Tierra de Jack',
    age: 800,
    description:
        'Jack es un aventurero intrépido conocido por sus hazañas imposibles. Con un corazón valiente y una mente astuta, ha viajado por tierras lejanas buscando la verdad y la justicia. Su reputación de héroe lo precede en todos los rincones del mundo.',
    imagePath: 'assets/Jack.jpg',
  ),
  Character(
    id: 3,
    name: 'Ezequiel',
    country: 'Fortaleza de Piedra',
    age: 500000000,
    description:
        'Ezequiel es un guardián ancestral de la Fortaleza de Piedra. Dotado de una conexión profunda con la tierra y la roca, posee poderes que le permiten manipular los elementos naturales. Su dedicación a proteger su tierra es inquebrantable y legendaria.',
    imagePath: 'assets/Ezequiel.jpg',
  ),
  Character(
    id: 4,
    name: 'Talon Hawkstrike',
    country: 'Desconocido',
    age: 36,
    description:
        'Un personaje envuelto en el misterio, sus verdaderos orígenes son desconocidos. Se dice que posee poderes extraordinarios y que ha caminado por mundos que pocos pueden imaginar. Su presencia inspira tanto admiración como intriga entre aquellos que lo conocen.',
    imagePath: 'assets/descarga.jpg',
  ),
  Character(
    id: 5,
    name: 'Alexander the Great',
    country: 'Tierra Antigna',
    age: 4600000,
    description:
        'Un héroe de tiempos antiquísimos, cuyas leyendas han sido contadas por generaciones. Su legado perdura hasta hoy, inspirando a nuevas generaciones de aventureros. Su sabiduría y experiencia siguen siendo fundamentales para la historia de nuestro mundo.',
    imagePath: 'assets/profile.jpg',
  ),
];
