import 'package:flutter_test/flutter_test.dart';
import 'package:rider_firebase_oak/logic/class/collection_class.dart';

void main() {
  test('RiderModel does not write its document id into the document', () {
    final created = DateTime(2023, 11, 26);
    final rider = RiderModel(
        id: 'abc', name: 'Test', age: 30, riderClass: 1, timeCreate: created);

    expect(rider.toJson(), {
      'name': 'Test',
      'age': 30,
      'riderClass': 1,
      'modifyOn': null,
      'timeCreate': created,
    });
  });
}
