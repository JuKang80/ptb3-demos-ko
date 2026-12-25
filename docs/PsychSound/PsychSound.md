# PsychSound — 사운드 폴더 개요 (OpenAL·PsychPortAudio)

- 원문: https://psychtoolbox.org/docs/PsychSound
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

PsychSound는 OpenAL과 PsychPortAudio에 기반한 Psychtoolbox 사운드 함수 폴더예요. 일반적인 오디오 캡처·출력은 PsychPortAudio 드라이버와 InitializePsychSound를 보라고 안내하고, 이 폴더의 나머지 설명은 3차원 공간화 사운드 출력이 필요할 때 읽으라고 해요.

## MOAL (Matlab OpenAL toolbox)

MATLAB 환경에서 저수준 OpenAL 명령을 네이티브 C/C++ 코드와 거의 같은 방식으로 직접 호출할 수 있게 해요. OpenGL용 MOGL에서 파생된 MOAL이 그 접근을 제공하고, OpenAL 함수마다 MATLAB 래퍼 M 파일이 하나씩 있으며 래퍼는 moalcore MEX 파일을 호출해요.

OpenAL은 Windows·Macintosh·Linux에서 동작하는 무료 크로스플랫폼 오디오 라이브러리로, 3차원 공간화 사운드, 다채널, 스트리밍, 오디오 캡처, 에코·리버브·감쇠·도플러 같은 효과를 다뤄요. 프로그래밍 모델이 OpenGL과 닮아서 OpenGL 프로그래머가 익숙하게 느낄 거라고 적어요. 원문은 이 대목을 "immediatels"라고 적어요.
[역주] immediately의 오타예요.

MATLAB 문법 차이는 세 가지예요. 첫째, 반환값은 C처럼 오른쪽 인자가 아니라 왼쪽 반환 인자로 받아요. 둘째, 인자 없는 명령은 빈 괄호를 쓰지 않아요(예: `alEnd;`). 셋째, AL·ALU·ALC 상수는 `AL_` 접두사 대신 `AL.` 접두사를 써요(예: `AL_TRUE` → `AL.TRUE`). AL 상수를 쓰는 서브루틴마다 `global AL;` 선언이 필요하고, ALC 상수에는 `global ALC`도 필요해요. 메인 스크립트에서는 먼저 `InitializeMatlabOpenAL;`을 호출해 초기화해요.

원문은 이 차이 목록의 번호를 전부 1.로 적고, 첫째 항목의 C 예시는 `alGetIntegerv(GLenum;`에서 끊겨 있어요.
[역주] 번호 매기기와 예시 괄호가 원문에서 완성되지 않은 상태예요.

## 제3자 OpenAL MEX 파일

속도가 필요하면 OpenAL 알고리즘을 C로 짜서 MATLAB MEX 파일로 컴파일할 수 있어요. 렌더링 컨텍스트 설정 코드는 넣지 않고 `InitializeMatlabOpenAL;`만 호출하면 오디오 장치와 OpenAL 렌더링 컨텍스트가 활성화돼요. 이식 가능한 MEX 작성법은 `Psychtoolbox/PsychSound/MOAL/source` 폴더를 보라고 해요.

## 알려진 한계

MATLAB에서의 렌더링 속도는 C/C++보다 조금 낮을 수 있지만 추상화 층이 얇아 대부분 응용은 크게 영향받지 않는다고 해요. 자동 생성할 수 없는 일부 OpenAL 확장 함수는 아직 구현되지 않았고, 운영체제와 사운드 하드웨어에 따른 제한도 있어요. 동시 재생 가능한 사운드 소스·채널 수, 오디오 처리 복잡도, 처리 지연, 3차원 공간 오디오 렌더링 품질이 하드웨어 등급에 따라 달라지는 대표 항목이에요.

## 구성

지원되는 OpenAL 저수준 함수는 `Psychtoolbox/PsychSound/MOAL/wrap/`에 있고 `_` 접두사 함수는 아직 구현되지 않았어요. 고수준 도우미 함수는 `Psychtoolbox/PsychSound/`와 하위 폴더에, 데모는 `Psychtoolbox/PsychDemos/SoundDemos`에 있어요. 원문은 문서 안내 문장을 "Lot's of documentation"이라고 적어요.
[역주] Lots의 오표기예요.
