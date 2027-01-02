# EyelinkDoTrackerSetup — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkDoTrackerSetup
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkDoTrackerSetup — 트래커 카메라 확인·캘리브레이션·검증 실행](../../docs/PsychHardware/EyelinkDoTrackerSetup.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkBasic

```matlab
result = EyelinkDoTrackerSetup(el [, sendkey])
```

- `el`: EyeLink 기본값(Eyelink default values)
- `sendkey`: 특정 모드로 바로 진입하도록 설정합니다. `sendkey`는 선택 인자이며, 콜백 기반 트래커 설정을 위해 `el.callback`이 정의되어 있으면 무시됩니다.
  - `'v'`: 검증(validation) 시작
  - `'c'`: 캘리브레이션(calibration) 시작
  - `'d'`: 드리프트 보정(drift correction) 시작
  - `13` 또는 `el.ENTER_KEY`: `'eye'` 설정 이미지 표시

`el.targetbeep=1` 또는 `el.feedbackbeep=1`이고 `el.callback` 함수가 기본값인 `PsychEyelinkDispatchCallback()`으로 설정되어 있으면, `EyelinkDoTrackerSetup()`이 내부적으로 `Snd()`를 사용하여 청각 피드백 음(auditory feedback tones)을 재생할 수 있습니다.

`EyelinkDoTrackerSetup`을 호출하는 스크립트에서 `PsychPortAudio`도 함께 사용하려면 `help Snd`를 읽어 `PsychPortAudio`와 EyeLink가 생성하는 피드백 사운드 간의 올바른 연동 방법을 확인하십시오. `help SR-ResearchDemos`에서 참조하는 데모들은 `help Snd`에 설명된 방법보다 더 나은 접근 방식을 보여 줍니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkDoTrackerSetup.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkDoTrackerSetup.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkDoTrackerSetup.m))
