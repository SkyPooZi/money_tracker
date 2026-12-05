class ValidateHelper {
  static const double maxAmount = 999999999999;

  static String? isTitleValidate(String value) {
    if (value.trim().isEmpty) {
      return 'Nama transaksi wajib diisi';
    }
    if (value.trim().length > 60) {
      return 'Nama transaksi maksimal 60 karakter';
    }
    return null;
  }

  static String? isSelectedValidate(Object? value, String label) {
    if (value == null || (value is String && value.trim().isEmpty)) {
      return '$label wajib dipilih';
    }
    return null;
  }

  static String? isAmountValidate(String value) {
    final text = value.trim();
    if (text.isEmpty) {
      return 'Nominal wajib diisi';
    }
    final parsed = double.tryParse(text);
    if (parsed == null) {
      return 'Nominal harus berupa angka';
    }
    return isAmountValueValidate(parsed);
  }

  static String? isAmountValueValidate(double value) {
    if (value < 0) {
      return 'Nominal tidak boleh negatif';
    }
    if (value == 0) {
      return 'Nominal harus lebih dari 0';
    }
    if (value > maxAmount) {
      return 'Nominal terlalu besar';
    }
    return null;
  }

  static String? isNameValidate(String value) {
    if (value.trim().isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    if (value.trim().length > 30) {
      return 'Nama maksimal 30 karakter';
    }
    return null;
  }

  static String? isDescriptionValidate(String value) {
    if (value.trim().length > 80) {
      return 'Deskripsi maksimal 80 karakter';
    }
    return null;
  }
}
