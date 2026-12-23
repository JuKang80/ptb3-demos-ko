# Screen('CloseMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-CloseMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('CloseMovie')` 문서 전체 요약·재구성 (단일 또는 전체 동영상 객체 닫기 및 리소스 해제). 단, 잘못된 핸들 처리나 재생 중 닫기·연관 **텍스처** 해제 여부 등 세부 동작은 원문 미기재(`미확인`).

## 개요

`Screen('CloseMovie')`는 `moviePtr`로 지정한 동영상 객체를 닫고 연결된 모든 리소스를 해제합니다.

```matlab
Screen('CloseMovie' [, moviePtr=all]);
```

- 원문 그대로: 지정된 동영상 객체를 닫고 관련된 모든 `"ressources"`를 해제합니다.
- **[역주]** 원문에 `"ressources"`(`resources`의 철자 오타)가 있습니다.

## 인자

- **`moviePtr`** (선택, 기본값 `all`): 닫을 동영상 객체 핸들. 생략하면 현재 열려 있는 모든 동영상을 닫습니다.

## 원문 미확인 사항

- 이미 닫힌 핸들이나 유효하지 않은 `moviePtr`를 전달했을 때의 동작(오류 발생 여부): `미확인`
- `Screen('PlayMovie', moviePtr, 0)`으로 정지하지 않은 상태에서 바로 닫을 때의 세부 동작: `미확인`
- `Screen('GetMovieImage')`로 이미 받아 둔 비디오 **텍스처**가 함께 자동 해제되는지 여부: `미확인`

## 관련 함수

- `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
