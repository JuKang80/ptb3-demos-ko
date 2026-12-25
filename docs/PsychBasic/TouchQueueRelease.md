# TouchQueueRelease

- **원문 URL**: https://psychtoolbox.org/docs/TouchQueueRelease
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `TouchQueueRelease` 문서 전체 요약·재구성 (호출 시그니처, `deviceIndex` 인자 및 역할, 공식 소스 경로). 단, `deviceIndex` 생략 가능 여부, 실행 중인 큐의 자동 중지 여부, 해제 후 재사용 절차, 반환값 유무 및 지원 운영체제 범위는 원문 미기재(`미확인`).

## 개요

`TouchQueueRelease`는 지정한 터치 입력 장치에 연결된 터치 큐(touch queue)를 해제하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/TouchQueueRelease.m`)

```matlab
TouchQueueRelease(deviceIndex)
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `deviceIndex` | 필수 | — | 터치 큐를 해제할 대상 터치 입력 장치 인덱스 |

- **[역주]** 같은 터치 큐 계열인 `TouchQueueCreate` 문서에서는 장치 식별 인자명을 `deviceNumber`로 표기하지만, 이 페이지의 시그니처에서는 `deviceIndex`로 표기합니다.

## 동작 요약

- 호출 시 지정한 `deviceIndex` 장치의 터치 큐를 해제합니다.

## 원문 미확인 사항

- `deviceIndex` 생략 가능 여부 및 생략 시 기본 장치 선택 동작: `미확인`
- `TouchQueueStop` 호출 없이 실행 중인 터치 큐를 바로 해제할 때 자동 중지 및 내부 버퍼 정리 여부: `미확인`
- 해제 후 동일 장치에서 터치 입력을 다시 받기 위한 재초기화 절차, 미생성 큐 해제 시 오류 여부, 반환값 유무 및 지원 운영체제 범위: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (터치 큐 계열 함수: `TouchQueueCreate`, `TouchQueueStart`, `TouchQueueStop`, `TouchEventAvail`, `TouchEventGet`, `TouchEventFlush`)
