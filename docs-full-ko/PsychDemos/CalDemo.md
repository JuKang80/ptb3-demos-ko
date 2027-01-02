# CalDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CalDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CalDemo — PsychCal 디스플레이 보정 구조·루틴 기본 데모](../../docs/PsychDemos/CalDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
CalDemo
```

`PsychCal` 보정(calibration) 구조체와 루틴의 기본적인 사용법을 시연합니다.

참고 항목(See also): `PsychCal`, `DKLDemo`, `RenderDemo`, `DumpMonCalSpd`

### 변경 이력

- `1/15/07` (`dhb`): 최초 작성.
- `9/27/08` (`dhb`): 파일 이름 입력 프롬프트 추가 및 플롯 레이블 정리. 감마 방법(gamma method) 선택 프롬프트 추가.
- `5/08/14` (`npc`): `@CalStruct` 객체를 통해 보정 데이터에 접근하도록 수정.
- `7/9/14` (`dhb`): PTB 기존 보정 코드 또는 새로운 객체 지향 보정 코드(GitHub의 `BrainardLabToolbox`에서 제공) 모두와 동작하도록 수정.
- `6/30/23` (`mk`): 하드웨어가 항상 256 슬롯 감마 CLUT를 가진다는 가정을 제거함. 대부분의 최신 하드웨어 기반 최신 시스템에서는 그렇지 않으며, 대신 `gammaTable`에서 크기를 가져오도록 변경함.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/CalDemo.m`
