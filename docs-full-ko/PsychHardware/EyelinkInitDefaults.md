# EyelinkInitDefaults — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkInitDefaults
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkInitDefaults — EyeLink 기본값·제어 코드 구조체 생성](../../docs/PsychHardware/EyelinkInitDefaults.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkBasic

EyeLink 기본값과 제어 코드(control code) 구조체를 초기화하고 합리적인 기본값으로 채웁니다.

사용법:

```matlab
el = EyelinkInitDefaults([window])
```

- `window`는 선택적인 `windowPtr`입니다. 지정하면 픽셀 좌표가 시선 추적기(eyetracker)로 전송됩니다.

이 값들은 M 파일 버전의 `dotrackersetup` 및 `dodriftcorrect`에서만 사용된다는 점에 유의합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkInitDefaults.m`
