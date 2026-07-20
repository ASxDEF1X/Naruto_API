import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/dio_client.dart';
import 'features/characters/data/api/characters_api.dart';
import 'features/characters/data/repositories/characters_repository_impl.dart';
import 'features/characters/domain/usecases/get_characters.dart';
import 'features/characters/presentation/cubit/characters_cubit.dart';
import 'features/characters/presentation/pages/characters_page.dart';

class DattebayoApp extends StatelessWidget {
  const DattebayoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final api = CharactersApi(DioClient.create());
    final repository = CharactersRepositoryImpl(api);
    final getCharacters = GetCharacters(repository);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dattebayo Characters',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => CharactersCubit(getCharacters)..loadCharacters(),
        child: const CharactersPage(),
      ),
    );
  }
}
