class ResetPassData {
  const ResetPassData({required this.newPassword, required this.resetToken});

  final String resetToken;
  final String newPassword;

  Map<String, String> toJson() {
    return {"resetToken": resetToken, "newPassword": newPassword};
  }
}
