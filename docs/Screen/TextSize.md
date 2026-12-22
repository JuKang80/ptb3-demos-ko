# Screen('TextSize')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextSize
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('TextSize')` 문서 전체 요약·재구성 (지정 창의 텍스트 크기 조회·설정, 새 창 기본 글꼴 크기 설정 방법 및 OS 의존 초기값 안내). 단, 크기 단위(pt vs px), OS별 초기 기본값 수치, `textSize` 생략 시 반환값 세부 동작, `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('TextSize')`는 지정한 창 `windowPtr`의 텍스트 크기(text size)를 조회하거나 설정합니다.

```matlab
oldTextSize=Screen('TextSize', windowPtr [,textSize]);
```

## 인자 및 동작

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 텍스트 크기를 조회하거나 설정할 대상 창 핸들 |
| `textSize` | 생략 시 조회 전용 | 새로 설정할 텍스트 크기 |
| `oldTextSize` | — | 이전(또는 현재) 텍스트 크기 반환값 |

- **새 창 기본 글꼴 크기 지정**: `Screen('Preference', 'DefaultFontSize')`를 호출해 새로 열리는 창에 적용될 기본 글꼴 크기를 설정할 수 있습니다.
- **초기 기본값**: 별도로 지정하지 않았을 때의 초기 기본 글꼴 크기는 운영체제에 따라 다릅니다(`operating system dependent`).

## 원문 미확인 사항

- `textSize`의 측정 단위(포인트 pt vs 픽셀 px) 및 허용 최소·최대값: `미확인`
- 운영체제(Windows, macOS, Linux)별 초기 기본 글꼴 크기 수치: `미확인`
- `textSize`를 생략하고 호출할 때 `oldTextSize`가 현재 설정된 크기를 반환한다는 명시적 문구(시그니처와 `Read/Set` 설명상 조회 용도이나 세부 동작 원문 미기재): `미확인`
- `Screen('DrawText')` 등 텍스트 렌더러 백엔드별 글꼴 크기 적용 차이: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen('Preference', 'DefaultFontSize')` 언급)
