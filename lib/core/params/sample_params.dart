class SampleParams {
  int? id;

  SampleParams({this.id});

  SampleParams copyWith({
    int? id,
  }) {
    return SampleParams(
      id: id ?? this.id,
    );
  }
}
