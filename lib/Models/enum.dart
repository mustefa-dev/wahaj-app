enum AccountBackRoute {
  login,
  signup,
  forgetPassword
}

enum OTPVerificationStatus {
  signup,
  resetPassword,
  noAction,
  update
}

enum PaymentProcessStatus {
  inProgress,
  success,
  fail,
}

enum ExamQuestionType {
  choose,
  complete,
  multiChoose,
  matching
}

enum ChallengeTypes {
  informationBank,
  storiesChallenge,
  sciExperiments,
}

enum Challenge {
  normal,
  timeChallenge
}

enum Exceptions {
  notFound,
  internalServerError,
  maintenance,
  connectionError
}

enum FavoriteType {
  // lectures,
  video,
  attachment
}