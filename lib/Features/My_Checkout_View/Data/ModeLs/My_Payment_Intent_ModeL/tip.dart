class MyTip {
  MyTip();

  factory MyTip.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('Tip.fromJson($json) is not implemented');
  }

  Map<String, dynamic> toJson() {
    throw UnimplementedError();
  }
}
