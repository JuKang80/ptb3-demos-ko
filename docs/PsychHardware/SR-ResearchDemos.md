# SR-ResearchDemos — EyeLink 통합 데모 폴더 안내

> 📘 원문 번역본: [SR-ResearchDemos — 원문 충실 번역](../../docs-full-ko/PsychHardware/SR-ResearchDemos.md)

Display PC(Psychtoolbox)와 EyeLink Host PC를 이더넷으로 연결해 캘리브레이션, 드리프트 보정, EDF 기록, 시선 연동(gaze-contingent) 온라인 처리를 구현하는 SR-Research 공식 데모 모음입니다.

## 자주 쓰는 예시

```matlab
% EyeLink 통합 데모 안내 확인 및 대표 데모 실행
help SR-ResearchDemos;
EyelinkPictureCustomCalibration;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(데모 폴더 안내)* | `SimplePicture`, `SimpleVideo`, `StereoPicture`, `MRI_BlockRecord`, `PursuitTarget`, `GazeContingent` 계열 데모 포함 | — |

## 주의할 점

- 실행 전 Display PC에 EyeLink Developers Kit를 설치하고 Host PC와의 이더넷 네트워크 설정을 완료해야 합니다.
- 온라인 시선 데이터는 모든 샘플·이벤트가 필요할 때 `GetNextDataType`/`GetFloatData`(시작 시 약 100 ms 버퍼 비우기 권장)를, 최저 지연 최신 위치가 필요할 때 `NewFloatSampleAvailable`/`NewestFloatSample`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SR-ResearchDemos](https://psychtoolbox.org/docs/SR-ResearchDemos) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [EyelinkToolbox](EyelinkToolbox.md), [EyelinkDemos](EyelinkDemos.md)</sub>
