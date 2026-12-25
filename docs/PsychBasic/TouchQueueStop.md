# TouchQueueStop

- **원문 URL**: https://psychtoolbox.org/docs/TouchQueueStop
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `TouchQueueStop` 문서 전체 요약·재구성 (호출 시그니처, `deviceIndex` 인자 및 역할, 공식 소스 경로). 단, `deviceIndex` 생략 가능 여부, 호출 시 기존 누적 이벤트 보존 여부, 미생성·이미 중지된 큐 호출 시 동작, 반환값 유무 및 지원 운영체제 범위는 원문 미기재(`미확인`).

## 개요

`TouchQueueStop`은 지정한 터치 입력 장치에서 해당 터치 큐(touch queue)로의 터치 이벤트 전달을 중지하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/TouchQueueStop.m`)

```matlab
TouchQueueStop(deviceIndex)
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `deviceIndex` | 필수 | — | 터치 이벤트 전달을 중지할 대상 터치 입력 장치 인덱스 |

- **[역주]** 같은 터치 큐 계열인 `TouchQueueCreate` 문서에서는 장치 식별 인자명을 `deviceNumber`로 표기하지만, 이 페이지의 시그니처에서는 `deviceIndex`로 표기합니다.

## 동작 요약

- 호출 시 지정한 `deviceIndex` 장치로부터 터치 큐로의 터치 이벤트 전달을 중지합니다.

## 원문 미확인 사항

- `deviceIndex` 생략 가능 여부 및 생략 시 기본 장치 선택 동작: `미확인`
- 이벤트 전달 중지 후 이미 큐에 저장되어 있던 기존 이벤트가 유지되는지 또는 비워지는지 여부: `미확인`
- 이미 중지된 큐나 사전에 생성되지 않은 큐에 호출했을 때의 동작, 반환값 유무 및 지원 운영체제 범위: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (터치 큐 계열 함수: `TouchQueueCreate`, `TouchQueueStart`, `TouchQueueRelease`, `TouchEventAvail`, `TouchEventGet`, `TouchEventFlush`)
