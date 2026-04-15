class CouponService {
  final _db = FirebaseFirestore.instance;

  Future<List<CouponModel>> getActiveCoupons() async {
    final now = DateTime.now();

    final res = await _db
        .collection('coupons')
        .where('isActive', isEqualTo: true)
        .get();

    return res.docs
        .map((e) => CouponModel.fromJson(e.data()))
        .where((c) => c.validTo.isAfter(now))
        .toList();
  }

  Future<CouponModel?> getCouponByCode(String code) async {
    final res = await _db
        .collection('coupons')
        .where('code', isEqualTo: code)
        .limit(1)
        .get();

    if (res.docs.isEmpty) return null;

    return CouponModel.fromJson(res.docs.first.data());
  }
}