import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TradeInRecord extends FirestoreRecord {
  TradeInRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "image_url" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "quality" field.
  String? _quality;
  String get quality => _quality ?? '';
  bool hasQuality() => _quality != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  bool hasColor() => _color != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  bool hasPrice() => _price != null;

  // "akb" field.
  String? _akb;
  String get akb => _akb ?? '';
  bool hasAkb() => _akb != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _imageUrl = snapshotData['image_url'] as String?;
    _quality = snapshotData['quality'] as String?;
    _color = snapshotData['color'] as String?;
    _price = snapshotData['price'] as String?;
    _akb = snapshotData['akb'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Trade_in');

  static Stream<TradeInRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TradeInRecord.fromSnapshot(s));

  static Future<TradeInRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TradeInRecord.fromSnapshot(s));

  static TradeInRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TradeInRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TradeInRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TradeInRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TradeInRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TradeInRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTradeInRecordData({
  String? name,
  String? imageUrl,
  String? quality,
  String? color,
  String? price,
  String? akb,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'image_url': imageUrl,
      'quality': quality,
      'color': color,
      'price': price,
      'akb': akb,
    }.withoutNulls,
  );

  return firestoreData;
}

class TradeInRecordDocumentEquality implements Equality<TradeInRecord> {
  const TradeInRecordDocumentEquality();

  @override
  bool equals(TradeInRecord? e1, TradeInRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.imageUrl == e2?.imageUrl &&
        e1?.quality == e2?.quality &&
        e1?.color == e2?.color &&
        e1?.price == e2?.price &&
        e1?.akb == e2?.akb;
  }

  @override
  int hash(TradeInRecord? e) => const ListEquality()
      .hash([e?.name, e?.imageUrl, e?.quality, e?.color, e?.price, e?.akb]);

  @override
  bool isValidKey(Object? o) => o is TradeInRecord;
}
