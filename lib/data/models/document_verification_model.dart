enum DocumentVerificationStatus { pending, verified, rejected }

class DocumentStatus {
  String documentId;
  DateTime uploadDate;
  DocumentVerificationStatus verificationStatus;
  String? rejectionReason; // Optional, used if the status is rejected
  String downloadUrl; // Field to store the document's downloadable link

  DocumentStatus({
    required this.documentId,
    required this.uploadDate,
    this.verificationStatus = DocumentVerificationStatus.pending,
    this.rejectionReason,
    required this.downloadUrl,
  });

  Map<String, dynamic> toJson() => {
        'documentId': documentId,
        'uploadDate': uploadDate.toIso8601String(),
        'verificationStatus': verificationStatus.toString().split('.').last,
        'rejectionReason': rejectionReason,
        'downloadUrl': downloadUrl, // Include in serialization
      };

  static DocumentStatus fromJson(Map<String, dynamic> data) => DocumentStatus(
        documentId: data['documentId'],
        uploadDate: DateTime.parse(data['uploadDate']),
        verificationStatus: DocumentVerificationStatus.values.firstWhere(
            (status) =>
                status.toString().split('.').last ==
                data['verificationStatus']),
        rejectionReason: data['rejectionReason'],
        downloadUrl: data['downloadUrl'], // Ensure this is fetched properly
      );
}
