// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductProvider)
final productProviderProvider = ProductProviderProvider._();

final class ProductProviderProvider
    extends $NotifierProvider<ProductProvider, int> {
  ProductProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productProviderHash();

  @$internal
  @override
  ProductProvider create() => ProductProvider();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$productProviderHash() => r'e5b7fff18e2d0426b2efbfe4fcc307dd89ec4a6e';

abstract class _$ProductProvider extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
