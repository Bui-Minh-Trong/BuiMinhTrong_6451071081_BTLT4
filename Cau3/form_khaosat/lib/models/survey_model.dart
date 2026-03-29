class SurveyModel {
  List<String> interests;
  String satisfaction;
  String notes;

  SurveyModel({
    List<String>? interests,
    this.satisfaction = 'Bình thường (Neutral)',
    this.notes = '',
  }) : interests = interests ?? [];
}