# PsychImaging — GPU 이미지 처리 파이프라인 설정

- 원문: https://psychtoolbox.org/docs/PsychImaging
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 매우 길어 설정 흐름과 대표 태스크만. 전체 태스크 목록은 미확인)

## 하는 일
Psychtoolbox GPU 이미지 처리 파이프라인의 흔한 기능을 간단히 설정·제어하는 함수예요. 자극 이미지의 기하 변환, 디스플레이 보정 같은 표준 시나리오를 이걸로 구성해요. 흔하지 않은 작업은 저수준 `Screen('HookFunction', ...)` 인터페이스를 써요.

## 설정 순서
1. `PsychImaging('PrepareConfiguration')` — 온스크린 창용 파이프라인 설정을 준비해요. 첫 단계예요.
2. `PsychImaging('AddTask', whichChannel, whichTask [, param...])` — 처리 목록에 태스크를 추가해요.
3. `PsychImaging('OpenWindow', ...)` — 설정대로 창을 열어요.

순서를 건너뛰면 AddTask 설정이 적용되지 않아요.

## 채널 지정
- `LeftView` / `RightView`: 스테레오 구성의 왼쪽·오른쪽 눈 채널
- `AllViews`: 양쪽 채널, 또는 단안 구성의 단일 채널
- `General`: 특정 뷰가 아닌 일반 요구 사항
- 그 밖에 특수 목적 채널로 `Compositor`, `FinalFormatting`, `Finalizer`가 있어요.

## 대표 태스크
- `UseRetinaResolution`: macOS Retina 디스플레이에서 축소된 프레임버퍼 대신 전체 네이티브 해상도를 선호하게 해요. 기본값은 연산 부담을 줄이고 옛 코드 호환을 위해 낮은 해상도 버퍼를 확대해 쓰는 방식이에요. 전체 해상도를 쓰면 호환 문제와 성능 저하가 생길 수 있어요. 전체화면이 아닌 창과 함께 쓰면 반환되는 rect 크기가 넘긴 rect와 달라지니 좌표 계산에 주의하세요.
- `UseFineGrainedTiming`: 가변 주사율(VRR)로 `when` 목표 시각에 더 가깝게 자극을 제시하려 해요. 환경이 지원하지 않으면 OpenWindow가 실패해요.
- `DisplayColorCorrection`: 표시 전 색 보정 방식을 골라요. 방법과 파라미터는 PsychColorCorrection 문서를 봐야 해요. (세부 방법은 이 파일에서 미확인)
- 스테레오 계열: `SideBySideCompressedStereo`, `InterleavedColumnStereo`, `InterleavedLineStereo`, `DualWindowStereo` 등 표시 방식별 태스크가 있어요.
- `UseVirtualFramebuffer`: 엄밀히 필요하지 않아도 가상 프레임버퍼를 켜요. 최소 버퍼는 색 채널당 8비트 고정소수점 정밀도예요.

[역주] 원문에 "scenarious" 같은 오타가 있어요. 의미에는 영향이 없어요.
