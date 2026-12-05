import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'user_profile_state.dart';

part 'user_profile_cubit.freezed.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit() : super(const UserProfileState());

  static const _keyName = 'profile_name';
  static const _keyDescription = 'profile_description';

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    const defaults = UserProfileState();

    emit(
      UserProfileState(
        name: prefs.getString(_keyName) ?? defaults.name,
        description: prefs.getString(_keyDescription) ?? defaults.description,
      ),
    );
  }

  Future<void> updateProfile({
    required String name,
    required String description,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    const defaults = UserProfileState();

    final cleanName = name.trim().isEmpty ? defaults.name : name.trim();
    final cleanDescription = description.trim().isEmpty
        ? defaults.description
        : description.trim();

    await prefs.setString(_keyName, cleanName);
    await prefs.setString(_keyDescription, cleanDescription);

    emit(UserProfileState(name: cleanName, description: cleanDescription));
  }
}
