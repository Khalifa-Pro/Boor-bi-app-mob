import 'package:hive/hive.dart';

part 'dette.g.dart';

@HiveType(typeId: 0)
class Dette extends HiveObject {
  @HiveField(0)
  String objet;

  @HiveField(1)
  int montant;

  @HiveField(2)
  String date;

  @HiveField(3)
  bool etat;

  Dette({
    required this.objet,
    required this.montant,
    required this.date,
    required this.etat,
  });
}
