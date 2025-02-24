import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/message_dialog_model/message_dialog_model.dart';
import 'package:grodno_sto/src/core/data/models/user_model/user_model.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState.profile()) {
    on<ProfileEvent>((event, emit) {

    });
  }
}
