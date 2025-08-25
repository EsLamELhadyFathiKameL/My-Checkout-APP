class MyMetadata {
  MyMetadata();

  factory MyMetadata.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('Metadata.fromJson($json) is not implemented');
  }

  Map<String, dynamic> toJson() {
    throw UnimplementedError();
  }
}
