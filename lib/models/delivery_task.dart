class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;

  DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
  });

  // Factory method untuk parsing dari JSON
  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'] as int,
      resi: json['resi'] as String,
      penerima: json['penerima'] as String,
      isDelivered: json['is_delivered'] as bool,
    );
  }

  // Method untuk convert ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'resi': resi,
      'penerima': penerima,
      'is_delivered': isDelivered,
    };
  }

  @override
  String toString() {
    return 'DeliveryTask(id: $id, resi: $resi, penerima: $penerima, isDelivered: $isDelivered)';
  }
}
