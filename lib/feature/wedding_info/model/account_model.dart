import 'package:wedding_invitation/assets/assets.gen.dart';

enum AccountModel {
  mother,
  me,
  wife,
  wifeMother,
  wifeFather;

  AssetGenImage get image {
    return switch (this) {
      AccountModel.mother => Assets.image.main.motherAccout,
      AccountModel.me => Assets.image.main.meAccount,
      AccountModel.wife => Assets.image.main.wifeAccount,
      AccountModel.wifeMother => Assets.image.main.wifeMotherAccount,
      AccountModel.wifeFather => Assets.image.main.wifeFatherAccount,
    };
  }

  String get accountNumber {
    return switch (this) {
      AccountModel.mother => '110473553421',
      AccountModel.me => '3333023376300',
      AccountModel.wife => '3028910518291',
      AccountModel.wifeMother => '70991020174307',
      AccountModel.wifeFather => '41291080909007',
    };
  }

  String get accountHolder {
    return switch (this) {
      AccountModel.mother => '김명숙',
      AccountModel.me => '염동욱',
      AccountModel.wife => '박혜민',
      AccountModel.wifeMother => '박종운',
      AccountModel.wifeFather => '임미숙',
    };
  }
}
