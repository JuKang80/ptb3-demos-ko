# DrawHighQualityUnicodeTextDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DrawHighQualityUnicodeTextDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DrawHighQualityUnicodeTextDemo — 고품질 유니코드 텍스트 그리기 데모](../../docs/PsychDemos/DrawHighQualityUnicodeTextDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DrawHighQualityUnicodeTextDemo
```

이 데모는 고품질의 안티앨리어싱된 텍스트와 유니코드(Unicode)로 인코딩된 일본어 텍스트를 그리는 방법을 보여 줍니다.

MacOS/X에는 일본어 문자를 지원하는 텍스트 글꼴이 미리 설치되어 있으므로 별도 설정 없이 바로 동작합니다. 적절한 글꼴을 선택하는 방법과 파일시스템에서 유니코드 텍스트를 읽는 방법은 데모 코드를 살펴보십시오. (주석 처리된) `SHIFT_JIS` -> Unicode 변환 읽기 코드는 최신 MATLAB 릴리스에서만 동작합니다. 이전 릴리스에서는 다른 접근 방식이 필요하며, PowerPC와 IntelMac 간에도 차이가 있습니다. 구형 MATLAB 6에서도 동작하도록 하기 위해 이 데모에서는 텍스트를 하드코딩했습니다.

MS-Windows에서는 일본어 텍스트를 그리기 위해 별도의 동아시아 글꼴 지원 키트(east-asian font support kit)를 설치해야 합니다.
설치 방법은 다음 링크를 참조하십시오:

http://www.coscom.co.jp/japanesefont/index.html

추가 정보는 다음 링크에서 확인할 수 있습니다:
http://www.alanwood.net/unicode/fonts_windows.html#japanese

이후에는 `"Courier New"` 글꼴로 텍스트 그리기가 "바로 동작"하는 것으로 보입니다. 글꼴 팩을 설치하지 않으면 일본어 문자 대신 작은 네모 상자만 표시됩니다.

MacOS/X에서는 `Screen` 환경설정 `'TextRenderer'`로 선택할 수 있는 세 가지 텍스트 렌더링/레이아웃 방식 중 하나를 고를 수 있습니다. 기본값은 `1`이며 Apple의 ATSU 텍스트 렌더러를 선택합니다. `0`으로 설정해도 ATSU를 선택하지만 텍스트 레이아웃에 다른 방식을 사용합니다. 각 방식마다 일부 특수 글꼴을 올바르게 그리지 못하는 고유한 약점이 있으므로, 최상의 결과를 얻기 위해 글꼴에 따라 방식을 선택해야 할 수 있습니다. 일반적인 표준 글꼴은 두 방식 모두 올바르게 처리합니다. `2`로 설정하면 Linux 텍스트 렌더링 플러그인(`help DrawTextPlugin` 참조)을 사용하는데, 경험상 모든 글꼴을 잘 처리하며 OSX ATSU 렌더러보다 성능도 뛰어납니다. 그러나 역사적으로 OSX에서 오랫동안 ATSU가 사용되어 왔고 각 레이아웃·렌더링 방식마다 텍스트 모양이 미세하게 달라지므로, 일관성을 위해 더 우수한 `2` 대신 OSX 기본 설정을 `1`로 유지하고 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DrawHighQualityUnicodeTextDemo.m`
