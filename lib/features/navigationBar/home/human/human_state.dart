part of 'human_cubit.dart';

class HumanState {}

class HumanInitial extends HumanState {}

class HumanLoading extends HumanState {}

class HumanSuccess extends HumanState {
  final List<HumanModel> human;
  HumanSuccess(this.human);
}

class HumanFailure extends HumanState {
  final String msg;
  HumanFailure(this.msg);
}
