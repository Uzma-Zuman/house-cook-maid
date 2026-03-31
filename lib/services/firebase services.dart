import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cook_model.dart';

class FirestoreService {
  final CollectionReference cooksCollection =
  FirebaseFirestore.instance.collection('cooks');

  final CollectionReference bookingHistoryCollection =
  FirebaseFirestore.instance.collection('bookingHistory');

  final CollectionReference chefsCollection =
  FirebaseFirestore.instance.collection('chefs');

  // Fetch all cooks from Firestore
  Stream<List<Cook>> getCooks() {
    return cooksCollection.snapshots().map((snapshot) {
      print("📡 Firestore Snapshot Received: ${snapshot.docs.length} documents");
      final CollectionReference chefsCollection =
      FirebaseFirestore.instance.collection('chefs');

      if (snapshot.docs.isEmpty) {
        print("⚠️ No cooks found in Firestore.");
      }

      List<Cook> cookList = snapshot.docs.map((doc) {
        try {
          Cook cook = Cook.fromJson(doc.data() as Map<String, dynamic>);
          print("✅ Successfully Parsed Cook: ${cook.name}");
          return cook;
        } catch (e) {
          print("❌ Error parsing Cook: $e");
          return Cook(
            name: "Error",
            service: "Error",
            image: "assets/error.png",
            rating: 0.0,
            reviews: 0,
          ); // Return a dummy cook to prevent crashes
        }
      }).toList();

      print("🔥 Final Cook List Length: ${cookList.length}");
      return cookList;
    });
  }

  Stream<List<Cook>> getbookingHistory() {
    return bookingHistoryCollection.snapshots().map((snapshot) {
      print("📡 Booking History Snapshot Received: ${snapshot.docs
          .length} documents");

      return snapshot.docs.map((doc) {
        try {
          Cook cook = Cook.fromJson(doc.data() as Map<String, dynamic>);
          print("✅ Successfully Parsed Booking History Cook: ${cook.name}");
          return cook;
        } catch (e) {
          print("❌ Error parsing Booking History Cook: $e");
          return Cook(
            name: "Error",
            service: "Unknown",
            image: "assets/error.png",
            rating: 0.0,
            reviews: 0,
            age: 0,
            location: "Unknown",
            zipCode: "00000",
          );
        }
      }).toList();
    });
  }

  Stream<Map<String, dynamic>?> getEstherHoward() {
    return chefsCollection.doc("Id 1").snapshots().map((doc) {
      if (!doc.exists) {
        print("⚠️ Esther Howard document does not exist in Firestore.");
        return null;
      }
      print("📡 Esther Howard Data: ${doc.data()}");
      return doc.data() as Map<String, dynamic>;
    });
  }
}
