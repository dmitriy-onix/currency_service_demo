import 'package:currency_service_demo/arch/data/local/base/key_value_storage.dart';

abstract class KeyValueReloadableStorage<T> extends KeyValueStorage<T> {
  Future<void> reload();
}
