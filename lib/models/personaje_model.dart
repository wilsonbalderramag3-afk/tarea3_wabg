class PersonajeModel {
  final int id;
  final String name;
 final String ki;
 final String maxKi;
 final String race;
 final String gender;
 final String description;
 final String image;
 final String affilition;

PersonajeModel({
    required this.id,
    required this.name,
    required this.ki,
    required this.maxKi,
    required this.race,
    required this.gender,
    required this.description,
    required this.image,
    required this.affilition
  });

  factory PersonajeModel.fromJson(Map<String, dynamic> json) {
    return PersonajeModel(
      id: (json['id'] as  num).toInt(),
      name: json['name']??'',
      ki: json['ki']??'',
      maxKi: json['maxKi']??'',
      race: json['race']??'',
      gender: json['gender']??'',
      description: json['description']??'',
      image: json['image']??'',
      affilition: json['affilition']??''
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'ki': ki,
      'maxKi': maxKi,
      'race': race,
      'gender': gender,
      'description': description,
      'image': image,
      'affilition': affilition
    };
  }

}