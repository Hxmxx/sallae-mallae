import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/logger.dart';

/// Firestore 데이터소스
class FirestoreDatasource {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Firestore 인스턴스 가져오기
  static FirebaseFirestore get instance => _firestore;

  /// 컬렉션 참조 가져오기
  static CollectionReference<T> collection<T>(String path) {
    return _firestore.collection(path).withConverter<T>(
      fromFirestore: (snapshot, _) => snapshot.data() as T,
      toFirestore: (value, _) => value as Map<String, dynamic>,
    );
  }

  /// 문서 참조 가져오기
  static DocumentReference<T> document<T>(String path) {
    return _firestore.doc(path).withConverter<T>(
      fromFirestore: (snapshot, _) => snapshot.data() as T,
      toFirestore: (value, _) => value as Map<String, dynamic>,
    );
  }

  /// 문서 읽기
  static Future<Map<String, dynamic>?> getDocument(String path) async {
    try {
      final doc = await _firestore.doc(path).get();
      if (doc.exists) {
        logger.d('문서 읽기 성공: $path');
        return doc.data();
      }
      logger.w('문서가 존재하지 않음: $path');
      return null;
    } catch (e) {
      logger.e('문서 읽기 실패: $path, 오류: $e');
      rethrow;
    }
  }

  /// 문서 생성
  static Future<void> createDocument(
    String path,
    Map<String, dynamic> data,
  ) async {
    try {
      await _firestore.doc(path).set(data);
      logger.d('문서 생성 성공: $path');
    } catch (e) {
      logger.e('문서 생성 실패: $path, 오류: $e');
      rethrow;
    }
  }

  /// 문서 업데이트
  static Future<void> updateDocument(
    String path,
    Map<String, dynamic> data,
  ) async {
    try {
      await _firestore.doc(path).update(data);
      logger.d('문서 업데이트 성공: $path');
    } catch (e) {
      logger.e('문서 업데이트 실패: $path, 오류: $e');
      rethrow;
    }
  }

  /// 문서 삭제
  static Future<void> deleteDocument(String path) async {
    try {
      await _firestore.doc(path).delete();
      logger.d('문서 삭제 성공: $path');
    } catch (e) {
      logger.e('문서 삭제 실패: $path, 오류: $e');
      rethrow;
    }
  }

  /// 컬렉션 쿼리
  static Future<List<Map<String, dynamic>>> getCollection(
    String path, {
    Query Function(Query query)? queryBuilder,
    int? limit,
  }) async {
    try {
      Query query = _firestore.collection(path);
      
      if (queryBuilder != null) {
        query = queryBuilder(query);
      }
      
      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      final documents = snapshot.docs
          .map((doc) => {
                'id': doc.id,
                ...doc.data() as Map<String, dynamic>,
              })
          .toList();
      
      logger.d('컬렉션 조회 성공: $path, 개수: ${documents.length}');
      return documents;
    } catch (e) {
      logger.e('컬렉션 조회 실패: $path, 오류: $e');
      rethrow;
    }
  }

  /// 실시간 스트림 구독
  static Stream<DocumentSnapshot> streamDocument(String path) {
    return _firestore.doc(path).snapshots();
  }

  /// 컬렉션 실시간 스트림 구독
  static Stream<QuerySnapshot> streamCollection(
    String path, {
    Query Function(Query query)? queryBuilder,
  }) {
    Query query = _firestore.collection(path);
    if (queryBuilder != null) {
      query = queryBuilder(query);
    }
    return query.snapshots();
  }

  /// 배치 쓰기
  static Future<void> batchWrite(
    List<Map<String, dynamic>> operations,
  ) async {
    try {
      final batch = _firestore.batch();
      
      for (final op in operations) {
        final path = op['path'] as String;
        final type = op['type'] as String;
        final data = op['data'] as Map<String, dynamic>?;

        switch (type) {
          case 'create':
            batch.set(_firestore.doc(path), data!);
            break;
          case 'update':
            batch.update(_firestore.doc(path), data!);
            break;
          case 'delete':
            batch.delete(_firestore.doc(path));
            break;
        }
      }

      await batch.commit();
      logger.d('배치 쓰기 성공: ${operations.length}개 작업');
    } catch (e) {
      logger.e('배치 쓰기 실패: $e');
      rethrow;
    }
  }
}

