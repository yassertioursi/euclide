abstract class UseCase<Type, Params> {
  const UseCase();

  Type call(Params params);
}

class NoParams {
  const NoParams();
}
