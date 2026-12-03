part of 'game_model.dart';

class GameModelAdapter extends TypeAdapter<GameModel> {
  @override
  final typeId = 0;

  @override
  GameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GameModel(
      id: (fields[0] as num).toInt(),
      title: fields[1] as String,
      thumbnail: fields[2] as String,
      shortDescription: fields[3] as String,
      genre: fields[4] as String,
      platform: fields[5] as String,
      publisher: fields[6] as String,
      releaseDate: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, GameModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.thumbnail)
      ..writeByte(3)
      ..write(obj.shortDescription)
      ..writeByte(4)
      ..write(obj.genre)
      ..writeByte(5)
      ..write(obj.platform)
      ..writeByte(6)
      ..write(obj.publisher)
      ..writeByte(7)
      ..write(obj.releaseDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameModelAdapter && runtimeType == other.runtimeType && typeId == other.typeId;
}
