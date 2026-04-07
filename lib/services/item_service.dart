import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/item.dart';

class ItemService {
  final CollectionReference<Map<String, dynamic>> _itemsRef = FirebaseFirestore
      .instance
      .collection('items');

  //create operation
  Future<void> addItem(Item item) async {
    await _itemsRef.add(item.toMap());
  }

  //read operation
  Stream<List<Item>> streamItems() {
    return _itemsRef.snapshots().map(
      (snap) => snap.docs.map((d) => Item.fromMap(d.id, d.data())).toList(),
    );
  }

  //update operation
  Future<void> updateItem(Item item) async {
    await _itemsRef.doc(item.id).update(item.toMap());
  }

  //delete operation
  Future<void> deleteItem(String id) async {
    await _itemsRef.doc(id).delete();
  }
}
