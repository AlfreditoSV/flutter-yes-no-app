import 'package:yes_no_app/domain/entities/yes_no.dart';
import 'package:yes_no_app/infraestructure/models/yes_no_model.dart';

class YesNoMap {

  static YesNo yesNoToEntity(YesNoModel model) {
    return YesNo(
      answer: model.answer,
      forced: model.forced,
      image: model.image,
    );
  }
}