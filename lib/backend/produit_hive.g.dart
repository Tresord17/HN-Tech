// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'produit_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProduitsAdapter extends TypeAdapter<Produits> {
  @override
  final int typeId = 1;

  @override
  Produits read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Produits(
      id: fields[0] as int,
      nom: fields[1] as String,
      description: fields[2] as String,
      categorie: fields[3] as int,
      images: (fields[4] as List).cast<String>(),
      prix: fields[5] as double,
      prixBase: fields[6] as double,
    );
  }

  @override
  void write(BinaryWriter writer, Produits obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nom)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.categorie)
      ..writeByte(4)
      ..write(obj.images)
      ..writeByte(5)
      ..write(obj.prix)
      ..writeByte(6)
      ..write(obj.prixBase);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProduitsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
