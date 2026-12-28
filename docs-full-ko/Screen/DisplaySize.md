# Screen('DisplaySize') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DisplaySize
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DisplaySize') — 디스플레이 물리 크기(mm) 조회](../../docs/Screen/DisplaySize.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[width, height]=Screen('DisplaySize', ScreenNumber);
```

`'ScreenNumber'`와 연결된 출력 디스플레이 장치의 물리적 너비와 높이를 반환합니다. 크기는 디스플레이 장치 자체가 운영체제에 보고하는 밀리미터(mm) 단위로 반환됩니다. MacOS-X에서 해당 디스플레이 장치의 EDID(Extended Display Identification Data)를 사용할 수 없는 경우, OS-X는 장치의 픽셀 단위 너비와 높이를 기준으로 `2.835` pixels/mm(72 DPI)의 해상도를 가정하여 크기를 추정합니다. 이는 EDID 지원 이전의 디스플레이에 대해 합리적인 추정치입니다. M$-Windows와 GNU/Linux에서 EDID 데이터가 누락된 경우의 동작은 알려져 있지 않습니다. 운영체제로부터 물리적 디스플레이 크기를 조회할 수 없는 경우 이 함수는 너비와 높이로 `0`을 반환합니다. 반환되는 정보는 각별히 주의해서 다루십시오. 일반적인 모니터나 비디오 프로젝터(video beamer)의 EDID 데이터가 실제로 얼마나 정확한지는 불분명합니다. 이 정보는 상당히 신뢰하기 어려울 수 있으며 따라서 오해를 불러일으킬 수 있습니다!

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
