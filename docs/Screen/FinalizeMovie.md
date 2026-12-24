# Screen('FinalizeMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FinalizeMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('FinalizeMovie')` 문서 전체 요약·재구성 (새 동영상 파일 생성 완료 및 파일시스템 저장). 단, `moviePtr` 생략 가능 여부, 유효하지 않은 핸들·빈 프레임 동영상 처리 및 디스크 쓰기 실패 시 동작은 원문 미기재(`미확인`).

## 개요

`Screen('FinalizeMovie')`는 `Screen('CreateMovie')`로 생성하고 프레임을 추가한 핸들 `moviePtr`의 새 동영상 파일 작성을 마무리하고 파일시스템에 저장합니다.

```matlab
Screen('FinalizeMovie', moviePtr);
```

- 원문 그대로: 핸들 `'moviePtr'`을 가진 새 동영상 파일 생성을 완료하고 `"store it to filesystem."` 합니다.
- **[역주]** 원문 `"to filesystem"`에 정관사가 빠져 있으며, 표준 영어 표기는 `"to the filesystem"`입니다.

## 인자

| 인자 | 필수 여부 | 설명 |
|---|---|---|
| `moviePtr` | 필수 | `Screen('CreateMovie')`로 생성해 마무리·저장할 동영상 파일 핸들 |

## 원문 미확인 사항

- `moviePtr`를 생략했을 때 생성 중인 모든 동영상을 일괄 마무리하는지 여부: `미확인`
- 이미 마무리된 핸들이나 유효하지 않은 `moviePtr` 전달 시 오류 동작 및 파일시스템 저장 실패 시 예외·반환값 처리: `미확인`
- `Screen('AddFrameToMovie')`로 프레임을 하나도 추가하지 않은 상태에서 호출했을 때의 파일 생성 결과: `미확인`

## 관련 함수

- `CreateMovie`, `AddFrameToMovie`, `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
