# Screen('DrawLine')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawLine
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('DrawLine')` 문서 전체 요약·재구성 (단일 선분 그리기, 시작·끝 좌표 인자, 기본 색상 `black` 및 `penWidth` 기본값 `1`). 단, 3원소 `[r g b]` 벡터 지원 여부, `penWidth`의 명시적 단위 및 하드웨어 상한, 스무딩·안티앨리어싱 및 다중 선분 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('DrawLine')`은 지정한 창 `windowPtr`에 시작점 `(fromH, fromV)`부터 끝점 `(toH, toV)`까지 직선(line) 하나를 그립니다.

```matlab
Screen('DrawLine', windowPtr [,color], fromH, fromV, toH, toV [,penWidth]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 선을 그릴 대상 창 핸들 |
| `color` | 검은색 (`black`) | 픽셀에 채울 CLUT 인덱스(스칼라 또는 `[r g b a]` 벡터) |
| `fromH` | (필수) | 시작점의 `x` 좌표(수평 위치) |
| `fromV` | (필수) | 시작점의 `y` 좌표(수직 위치) |
| `toH` | (필수) | 끝점의 `x` 좌표(수평 위치) |
| `toV` | (필수) | 끝점의 `y` 좌표(수직 위치) |
| `penWidth` | `1` | 선 두께 |

- **기본 색상 주의**: `FillRect`, `FillOval`, `FillPoly` 등 많은 도형 함수의 기본 색상이 흰색(`white`)인 것과 달리, `DrawLine`의 `color` 기본값은 **검은색(`black`)**입니다.

## 원문 미확인 사항

- 3원소 `[r g b]` 색상 벡터 전달 가능 여부(원문에는 스칼라 또는 `[r g b a]` 벡터만 기재): `미확인`
- `penWidth`의 명시적 단위(픽셀 여부) 및 하드웨어가 허용하는 최소·최대 선 두께 제한: `미확인`
- 안티앨리어싱(스무딩) 적용 여부 및 단일 호출로 여러 선분을 그리는 기능 지원 여부(다중 선분 일괄 그리기는 관련 함수 `DrawLines` 참고): `미확인`

## 관련 함수

- `DrawLines`
