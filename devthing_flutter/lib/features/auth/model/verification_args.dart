enum VerificationFlow {
  signup,
  login,
  changeEmail,
}

class VerificationArgs {
  final String email;
  final VerificationFlow flow;

  const VerificationArgs({
    required this.email,
    required this.flow,
  });
}