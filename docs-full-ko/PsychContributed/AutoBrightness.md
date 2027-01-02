# AutoBrightness — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AutoBrightness
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AutoBrightness — Mac 자동 밝기 조절 켜고 끄기 (구식)](../../docs/PsychContributed/AutoBrightness.md)

---

##### > Psychtoolbox > PsychContributed > AutoBrightness

```matlab
[oldSetting, status] = AutoBrightness([screenNumber=0][, newSetting])
```

**구식(OBSOLETE):** 대신 `MacDisplaySettings`를 사용하십시오. 더 빠르고 신뢰성이 높습니다.

기존 프로그램을 지원하기 위해 이 함수는 단순히 `MacDisplaySettings`를 호출하도록 다시 작성되었습니다. 그러나 아래 내용을 모델로 삼아 `AutoBrightness` 호출을 `MacDisplaySettings` 직접 호출로 교체하는 것이 가장 좋습니다. `AutoBrightness`가 필요하다면 `MacDisplaySettings`가 제공하는 다른 제어 기능도 함께 필요할 가능성이 높습니다.

`AUTOBRIGHTNESS`는 Mac OS X의 `시스템 환경설정(System Preferences) > 디스플레이(Displays)` 패널에 있는 "자동으로 밝기 조절(Automatically adjust brightness)" 체크박스를 읽고 설정합니다. 함수 인자 `"newSetting"`(정수 `0` 또는 `1`)은 자동 밝기 기능을 켤지(`newSetting==1`) 끌지(`newSetting==0`)를 지정합니다. 인자 없이 호출하거나 `0`, `1` 이외의 값을 전달하면 아무것도 변경되지 않습니다. 현재 상태는 항상 반환값 `oldSetting`(`0` 또는 `1`)에 보고됩니다. 선택적 반환값 `"status"`는 AppleScript가 실패하지 않는 한 항상 `0`입니다.

### 변경 이력

- `May 21`: `denis.pelli@nyu.edu`가 Psychtoolbox용으로 작성.
- `June 1`: Mario Kleiner가 어떤 화면을 지정할지 선택하는 테스트되지 않은 코드를 추가해 MATLAB에 통합.
- `June 11, 2015`: Denis가 반환 인자를 문자열에서 `double`로 변환.
- `May 6, 2020`: Denis Pelli가 (Mario의 제안에 따라) 새 `MacDisplaySettings` 호출로 대체.

관련 항목: `MacDisplaySettings.m`

May 6, 2020, `denis.pelli@nyu.edu`

---

- 원문 파일 경로: `Psychtoolbox/PsychContributed/AutoBrightness/AutoBrightness.m`
