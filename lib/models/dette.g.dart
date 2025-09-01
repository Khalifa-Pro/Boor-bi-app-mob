// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dette.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DetteAdapter extends TypeAdapter<Dette> {
  @override
  final int typeId = 0;

  @override
  Dette read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Dette(
      objet: fields[0] as String,
      montant: fields[1] as int,
      date: fields[2] as String,
      etat: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Dette obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.objet)
      ..writeByte(1)
      ..write(obj.montant)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.etat);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DetteAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
