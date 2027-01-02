# TurnTableDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TurnTableDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TurnTableDemo — 가상 턴테이블 DJ 데모](../../docs/PsychDemos/TurnTableDemo.md)

---

##### > Psychtoolbox > PsychDemos

`TurnTableDemo` — 내면의 DJ 감각을 키워 주는 시뮬레이션 턴테이블입니다.

### 사용법 (Usage):

```matlab
TurnTableDemo([wavfilename][, wavfilenames])
```

### 무료 샘플 루프 다운로드 위치:

https://www.musicradar.com/news/tech/free-music-samples-download-loops-hits-and-multis-217833/66/1

이 파일들을 홈 디렉터리 아래 `'Music/'` 하위 폴더에 설치하십시오. 또는 이 데모의 두 번째 호출 매개변수 `'wavfilenames'`에 `.wav` 오디오 파일 이름들의 셀 배열(cell array)을 지정하여, 키보드의 여러 효과 키에 사용할 오디오 샘플 루프로 쓸 수도 있습니다.

선택적 첫 번째 매개변수 `'wavfilename'`은 가상 턴테이블에서 재생할 `.wav` 오디오 파일의 이름을 정의합니다.

### 키와 의미 (Keys and their meaning):

- `ESCape` = 데모 종료.
- `space` = 턴테이블 음소거 / 음소거 해제.
- 왼쪽 `SHIFT` = 키를 누르고 있는 동안 턴테이블을 일시적으로 음소거.
- `'r'` = 턴테이블의 회전식(rotational) 스크래치 제어와 선형(linear) 스크래치 제어 간 전환.
- 아무 키 = 연결된 사운드 샘플 루프를 1회 재생(one-shot playback).
- 아무 키 + 왼쪽 `ALT` = 연결된 샘플 루프를 연속 반복 재생(continuous looped playback).
- 아무 키 + 오른쪽 `SHIFT` = 샘플 루프의 연속 반복 재생 중지.

마우스 커서가 턴테이블 안에 있는 상태에서 마우스 버튼이나 터치 태블릿을 누르거나, 터치스크린에서 턴테이블 안쪽을 손가락으로 터치하면 턴테이블을 수동으로 "스크래치(scratch)" 제어할 수 있습니다. 그렇지 않으면 턴테이블이 스스로 회전합니다.

Griffin PowerMate 노브(knob) 또는 호환 입력 장치가 연결되어 있다면, 그 다이얼로 가상 턴테이블을 구동해 한층 더 실감 나는 스크래치 경험을 즐길 수 있습니다!

내면의 DJ를 깨워 보십시오!

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/TurnTableDemo.m`
