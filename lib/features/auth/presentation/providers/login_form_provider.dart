import 'package:formz/formz.dart';
import 'package:riverpod/riverpod.dart';
import 'package:teslo_shop/features/shared/shared.dart';

class LoginFormState {
  final bool isPosting;
  final bool isFormPosted;
  final bool isValid;
  final Email isValidEmail;
  final Password isPassword;

  LoginFormState({
    this.isPosting = false,
    this.isFormPosted = false,
    this.isValid = false,
    this.isValidEmail = const Email.pure(),
    this.isPassword = const Password.pure(),
  });

  LoginFormState copyWith({
    bool? isPosting,
    bool? isFormPosted,
    bool? isValid,
    Email? isValidEmail,
    Password? isPassword,
  }) =>
      LoginFormState(
        isPosting: isPosting ?? this.isPosting,
        isFormPosted: isFormPosted ?? this.isFormPosted,
        isValid: isValid ?? this.isValid,
        isValidEmail: isValidEmail ?? this.isValidEmail,
        isPassword: isPassword ?? this.isPassword,
      );
  @override
  String toString() {
    return '''
    LoginFormState:
      isPosting: $isPosting,
      isFormPosted: $isFormPosted,
      isValid: $isValid,
      isValidEmail: $isValidEmail,
      isPassword: $isPassword,
    
    ''';
  }
}

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  LoginFormNotifier() : super(LoginFormState());

  void onEmailChange(String value) {
    final email = Email.dirty(value);
    state = state.copyWith(
      isValidEmail: email,
      isValid: Formz.validate([email, state.isPassword]),
    );
  }

  void onPasswordChange(String value) {
    final password = Password.dirty(value);
    state = state.copyWith(
      isPassword: password,
      isValid: Formz.validate([state.isValidEmail, password]),
    );
  }

  onFormSubmit() {
    _touchEveryField();
    if (!state.isValid) return;
    print(state);
  }

  _touchEveryField() {
    final email = Email.dirty(state.isValidEmail.value);
    final password = Password.dirty(state.isPassword.value);

    state = state.copyWith(
      isFormPosted: true,
      isValidEmail: email,
      isPassword: password,
      isValid: Formz.validate([email, password]),
    );
  }
}

final LoginFormProvider =
    StateNotifierProvider<LoginFormNotifier, LoginFormState>(
  (ref) => LoginFormNotifier(),
);
