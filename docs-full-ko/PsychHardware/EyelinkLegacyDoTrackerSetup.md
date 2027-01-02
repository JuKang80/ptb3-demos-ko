# EyelinkLegacyDoTrackerSetup — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkLegacyDoTrackerSetup
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkLegacyDoTrackerSetup — 구형 트래커 설정 함수 (deprecated)](../../docs/PsychHardware/EyelinkLegacyDoTrackerSetup.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkBasic > EyelinkBasicLegacy

사용법:

```matlab
result = EyelinkLegacyDoTrackerSetup(el [, sendkey])
```

**참고**: 이 함수는 지원이 중단(deprecated)되어 더 이상 유지 관리되지 않으며 사용을 권장하지 않습니다. 최신 방식을 사용하려면 대신 `EyelinkDoTrackerSetup()`을 사용합니다.

- `el`: EyeLink 기본값 구조체.
- `sendkey`: 특정 모드로 바로 진입하도록 설정합니다. `sendkey`는 선택 인자이며, 콜백 기반 트래커 설정을 위해 `el.callback`이 정의되어 있으면 무시됩니다.
  - `'v'`: 검증(validation) 시작
  - `'c'`: 보정(calibration) 시작
  - `'d'`: 드리프트 보정(driftcorrection) 시작
  - `13` 또는 `el.ENTER_KEY`: 안구(`'eye'`) 설정 이미지 표시

`el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback` 함수가 기본값인 `PsychEyelinkDispatchCallback()`으로 설정되어 있으면 `EyelinkLegacyDoTrackerSetup()`은 내부적으로 `Beeper()`와 `Snd()`를 사용하여 청각 피드백 음을 재생합니다. `EyelinkLegacyDoTrackerSetup`을 호출하는 스크립트에서 `PsychPortAudio`도 함께 사용하려면 `help Snd`를 참고하여 `PsychPortAudio`와 EyeLink가 생성하는 피드백 음이 올바르게 상호 동작하도록 설정하는 방법을 확인합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkBasicLegacy/EyelinkLegacyDoTrackerSetup.m`
