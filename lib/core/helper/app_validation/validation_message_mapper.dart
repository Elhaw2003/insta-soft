import 'package:insta_soft_app/core/helper/app_validation/validation.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class ValidationMessageMapper {
  ValidationMessageMapper._();

  static String? mapEmail(EmailValidationResult? result) {
    switch (result) {
      case EmailValidationResult.empty:
        return AppStrings.emailRequired;
      case EmailValidationResult.invalid:
        return AppStrings.emailInvalid;
      case null:
        return null;
    }
  }

  static String? mapPassword(PasswordValidationResult? result) {
    switch (result) {
      case PasswordValidationResult.empty:
        return AppStrings.passwordRequired;
      case PasswordValidationResult.short:
        return AppStrings.passwordShort;
      case PasswordValidationResult.noLowercase:
        return AppStrings.passwordNoLowercase;
      case PasswordValidationResult.noUppercase:
        return AppStrings.passwordNoUppercase;
      case PasswordValidationResult.noNumber:
        return AppStrings.passwordNoNumber;
      case PasswordValidationResult.noSpecialCharacter:
        return AppStrings.passwordNoSpecialCharacter;
      case null:
        return null;
    }
  }

  static String? mapName(NameValidationResult? result) {
    switch (result) {
      case NameValidationResult.empty:
        return AppStrings.nameRequired;
      case NameValidationResult.tooShort:
        return AppStrings.nameTooShort;
      case null:
        return null;
    }
  }

  static String? mapPhone(PhoneValidationResult? result) {
    switch (result) {
      case PhoneValidationResult.empty:
        return AppStrings.phoneRequired;
      case PhoneValidationResult.invalid:
        return AppStrings.phoneInvalid;
      case null:
        return null;
    }
  }

  static String? mapConfirmPassword(ConfirmPasswordValidationResult? result) {
    switch (result) {
      case ConfirmPasswordValidationResult.empty:
        return AppStrings.confirmPasswordRequired;
      case ConfirmPasswordValidationResult.notMatch:
        return AppStrings.confirmPasswordNotMatch;
      case null:
        return null;
    }
  }

  static String? validateEmail(String? value) =>
      mapEmail(AppValidator.emailValidation(value));

  static String? validatePassword(String? value) =>
      mapPassword(AppValidator.passwordValidation(value));

  static String? validateName(String? value) =>
      mapName(AppValidator.nameValidation(value));

  static String? validatePhone(String? value) =>
      mapPhone(AppValidator.phoneValidation(value));

  static String? validateConfirmPassword({
    String? password,
    String? confirmPassword,
  }) =>
      mapConfirmPassword(
        AppValidator.confirmPasswordValidation(
          password: password,
          confirmPassword: confirmPassword,
        ),
      );
}
