class CharacterModel {
  final String imageUrl;
  final String year;
  final String name;

  CharacterModel({required this.imageUrl, required this.year, required this.name});
}

List<CharacterModel> getCharacterImage(){
  const naruto = "https://tse2.mm.bing.net/th/id/OIP.sXVeFKKL3fOj0r4ow71KDQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3";
  const saske = "https://tse4.mm.bing.net/th/id/OIP.eq4ACMCdd1YoEx61hLnXEgHaFs?rs=1&pid=ImgDetMain&o=7&rm=3";
  const minato = "https://tse3.mm.bing.net/th/id/OIP.6SwMpLmAUIEnUtedRnGQzQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3";
  const sakura = "https://tse4.mm.bing.net/th/id/OIP.2IfVbx-hUh4-npABwlLHsQHaFj?rs=1&pid=ImgDetMain&o=7&rm=3";
   return [
     CharacterModel(imageUrl: naruto, year: "18", name: "Naruto"),
     CharacterModel(imageUrl: saske, year: "17", name: "Saske"),
     CharacterModel(imageUrl: minato, year: "33", name: "Minato"),
     CharacterModel(imageUrl: sakura, year: "19", name: "Sakura"),
   ];
}