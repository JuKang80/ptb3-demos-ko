# EyelinkUpdateDefaults — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/EyelinkUpdateDefaults
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [EyelinkUpdateDefaults — 변경한 EyeLink 기본값 구조체를 콜백에 반영](../../docs/PsychHardware/EyelinkUpdateDefaults.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkBasic

사용법:

```matlab
EyelinkUpdateDefaults(el)
```

이 함수는 보정(calibration) 기본값 구조체에 적용한 변경 사항을 콜백(callback) 함수로 전달합니다. `EyelinkInitDefaults`의 출력 구조체를 수정한 경우 `EyelinkInitDefaults` 호출 이후에 이 함수를 호출합니다. 예:

```matlab
el = EyelinkInitDefaults(window);
el.backgroundColour = BlackIndex(window);
EyelinkUpdateDefaults(el);
```

### 변경 이력

- 27-1-2011 NJ: 최초 작성
- 19-12-2012 IA: 하드코딩된 콜백 수정

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/EyelinkUpdateDefaults.m`
