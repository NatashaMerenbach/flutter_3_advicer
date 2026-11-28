import 'package:flutter_3_advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads fake advice and ignores requests while loading', () async {
    final cubit = AdvicerCubit();
    final states = <AdvicerCubitState>[];
    final subscription = cubit.stream.listen(states.add);
    final loaded = cubit.stream.firstWhere((state) => state is AdvicerLoaded);
    final request = cubit.adviceRequested();
    await cubit.adviceRequested();
    await request;
    await loaded;
    await cubit.close();
    await subscription.cancel();

    expect(states, hasLength(2));
    expect(states.first, isA<AdvicerLoading>());
    expect(
      states.last,
      isA<AdvicerLoaded>().having(
        (state) => state.advice,
        'advice',
        'fake advice to test',
      ),
    );
  });
}
