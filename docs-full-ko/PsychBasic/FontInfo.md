# FontInfo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FontInfo
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FontInfo — 설치된 시스템 폰트 정보 조회 (OS X 전용)](../../docs/PsychBasic/FontInfo.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
numFonts = FontInfo('NumFonts');         % 설치된 폰트 개수 반환
fontInfoStructArray = FontInfo('Fonts'); % 폰트 정보 구조체 배열 반환
versionInfo = FontInfo('Version');       % Fonts 명령의 버전 정보 반환
```

### OS X

컴퓨터에 설치된 텍스트 폰트(text fonts)에 관한 정보를 반환합니다. `FontInfo`는 `Screen('DrawText')`와 함께 사용하여 요구 사항을 만족하는 화면 폰트를 선택하는 데 활용할 수 있습니다. `FontInfo('Fonts')`는 폰트 파일 자체가 어떤 정보를 제공하는지에 따라 반환되는 구조체의 일부 필드를 비워 둘 수 있습니다. 특히 `verticalMetrics`와 `horizontalMetrics` 하위 구조체는 비어 있는 경우가 많습니다.

특정 폰트에 연결된 폰트 번호(font number)는 컴퓨터를 재시작하거나 설치된 폰트를 변경하면 바뀔 수 있습니다. 따라서 스크립트 안에 폰트 번호를 하드코딩하지 않아야 합니다. 대신 스크립트에서는 폰트 이름(font names)을 사용하여 폰트를 지정합니다. `Screen('TextFont')`에 폰트 이름을 직접 전달하거나, `FontInfo` 함수가 반환한 표를 사용해 원하는 조건을 만족하는 폰트 번호를 찾을 수 있습니다. 그러한 조건에는 폰트 이름 자체도 포함될 수 있습니다.

### OS 9, WINDOWS, Linux

`FontInfo`는 OS-9, Windows, Linux에는 존재하지 않습니다.

---

### 관련 항목 (See also)

`Screen`, `Screen('TextFont')`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/FontInfo.m`
