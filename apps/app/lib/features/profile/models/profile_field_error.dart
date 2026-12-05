/// Why a profile form value was refused before sending.
enum ProfileFieldError {
  headlineTooLong,
  bioTooLong,
  objectiveTooLong,
  descriptionTooLong,
  urlInvalid,
  emailInvalid,
  phoneInvalid,
  yearInvalid,
  yearOrder,
  dateOrder,
  dobInvalid,
  cgpaInvalid,
  required,
  tooManySkills,
  fileTypeInvalid,
  fileTooLarge,
}
