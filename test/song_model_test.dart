import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:mastermediaplayer/common/models/song_model.dart';

void main() {
  test('Song cover art round trips through base64', () {
    final song = Song(
      title: 'Test Song',
      artist: 'Test Artist',
      albumTitle: 'Test Album',
      songUrl: '/music/test.mp3',
      coverImageUrl: Uint8List.fromList(List<int>.generate(20, (i) => i)),
    );

    final map = song.toMap();
    final encoded = map['coverImageUrl'] as String;
    expect(encoded, isNotEmpty);

    final restored = Song.fromJson(song.toJson());
    expect(restored.title, 'Test Song');
    expect(restored.songUrl, '/music/test.mp3');
    // The cover art must survive the (de)serialization round trip.
    expect(restored.coverImageUrl, isNotNull);
    expect(restored.coverImageUrl!.length, 20);
  });

  test('Song handles legacy / invalid stored cover art gracefully', () {
    // A short string is treated as the missing-cover sentinel.
    expect(Song.convertStringToUint8List('short'), isNotNull);
    // Garbage that is not valid base64 is also handled gracefully.
    final result = Song.convertStringToUint8List('not-base64!!!');
    expect(result, isNotNull);
  });
}
