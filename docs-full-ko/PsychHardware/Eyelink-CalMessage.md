# Eyelink('CalMessage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-CalMessage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('CalMessage') — 보정·검증 결과 메시지 조회](../../docs/PsychHardware/Eyelink-CalMessage.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result, messageString] = Eyelink('CalMessage');
```

마지막 Calibration(교정), 검증(validation) 또는 드리프트 보정(Drift correction) 결과와 관련된 `'messageString'` 텍스트를 반환합니다. 이 문자열에는 보통 오류나 기타 통계 정보가 포함됩니다.
