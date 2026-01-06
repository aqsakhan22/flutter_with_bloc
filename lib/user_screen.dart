import 'package:examplewithbloc/user_bloc/user_bloc.dart';
import 'package:examplewithbloc/user_bloc/user_event.dart';
import 'package:examplewithbloc/user_bloc/user_state.dart';
import 'package:examplewithbloc/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User Screeb'),),
      body: BlocProvider(
        create: (_) => UserBloc(UserRepository())..add(FetchUsersEvent()),
        child: Scaffold(
          appBar: AppBar(title: Text("Users")),
          body: BlocBuilder<UserBloc, UserState>(
            builder: (context, state) {
              if (state is UserLoading) {
                return Center(child: CircularProgressIndicator());
              }
              else if (state is UserLoaded) {
                return ListView.builder(
                  itemCount: state.users.length,
                  itemBuilder: (context, index) {
                    final user = state.users[index];
                    return ListTile(
                      title: Text("${user.firstName} ${user.lastName}"),
                      subtitle: Text(user.email),
                    );
                  },
                );
              }
              else if (state is UserError) {
                return Center(child: Text(state.message));
              }
              return SizedBox();
            },
          ),
        ),
      )

    );
  }
}
