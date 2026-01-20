# Riverpod 사용 가이드

## 개요

이 프로젝트는 **Riverpod + Riverpod Annotation + Riverpod Generator + Build Runner** 조합을 사용하여 상태 관리를 구현합니다.

## 패키지 구성

### 1. Riverpod

- **패키지**: `riverpod`, `flutter_riverpod`
- **역할**: 상태 관리 라이브러리
- **버전**: `^3.1.0`

### 2. Riverpod Annotation

- **패키지**: `riverpod_annotation`
- **역할**: 코드 생성을 위한 어노테이션 제공
- **버전**: `^4.0.0`

### 3. Riverpod Generator

- **패키지**: `riverpod_generator`
- **역할**: 어노테이션 기반 코드 자동 생성
- **버전**: `^4.0.0+1`

### 4. Build Runner

- **패키지**: `build_runner`
- **역할**: 코드 생성 실행 도구
- **버전**: `^2.4.0`

### 5. Riverpod Lint

- **패키지**: `riverpod_lint`
- **역할**: Riverpod 사용 시 린트 규칙 제공
- **버전**: `^3.1.0`

## 사용법

### 1. Provider 작성

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_provider.g.dart';

@riverpod
class ProductNotifier extends _$ProductNotifier {
  @override
  List<Product> build() {
    return [];
  }

  void addProduct(Product product) {
    state = [...state, product];
  }
}
```

### 2. 코드 생성

```bash
# 코드 생성 실행
flutter pub run build_runner build

# 파일 변경 감지하여 자동 생성
flutter pub run build_runner watch
```

### 3. Provider 사용

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider 읽기
final products = ref.watch(productNotifierProvider);

// Provider 수정
ref.read(productNotifierProvider.notifier).addProduct(product);
```

## 주요 기능
<!-- 추후 추가 -->

## 주의사항

- 코드 수정 후 `build_runner`를 실행하여 `.g.dart` 파일을 생성해야 합니다
- `analysis_options.yaml`에 `riverpod_lint` 플러그인이 활성화되어 있어야 합니다
