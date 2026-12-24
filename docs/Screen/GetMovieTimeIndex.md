# Screen('GetMovieTimeIndex')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetMovieTimeIndex
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('GetMovieTimeIndex')` 문서 전체 요약·재구성 (동영상 객체의 현재 시간 인덱스 조회). 단, 이 문서 단독 기준 `timeindex`의 명시적 단위 및 정지·종료·오류 상태 반환값은 원문 미기재(`미확인`).

## 개요

`Screen('GetMovieTimeIndex')`는 동영상 객체 `moviePtr`의 현재 시간 인덱스(`timeindex`)를 반환합니다.

```matlab
timeindex = Screen('GetMovieTimeIndex', moviePtr);
```

- **[역주]** 공식 문서의 `See also` 목록에 자기 자신(`GetMovieTimeIndex`)이 포함되어 있습니다.

## 인자 및 반환값

| 항목 | 구분 | 설명 |
|---|---|---|
| `moviePtr` | 입력(필수) | 현재 시간 위치를 조회할 동영상 객체 핸들 |
| `timeindex` | 출력 | 동영상 객체의 현재 시간 인덱스 |

## 원문 미확인 사항

- 이 문서 원문에 직접 기재되지 않은 `timeindex`의 단위(관련 함수 `Screen('SetMovieTimeIndex')`의 기본 시간 인덱스는 초 단위이나, 본 페이지 자체에는 단위 미명시): `미확인`
- 동영상이 아직 재생 전이거나 일시정지·재생 완료 상태일 때의 반환값 및 유효하지 않은 `moviePtr` 전달 시 동작: `미확인`

## 관련 함수

- `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
