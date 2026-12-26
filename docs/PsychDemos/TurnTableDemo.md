# TurnTableDemo — 가상 턴테이블 데모

- 원문: https://psychtoolbox.org/docs/TurnTableDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`TurnTableDemo([wavfilename][, wavfilenames])`

내면의 DJ를 키우는 시뮬레이션 턴테이블 PsychDemos 데모예요. 무료 샘플 루프는 http://www.musicradar.com/news/tech/free-music-samples-download-loops-hits-and-multis-217833/66/1 에서 내려받을 수 있다고 안내해요. 그 파일들을 홈 디렉터리의 `Music/` 하위 폴더에 설치하거나, 키보드의 서로 다른 효과 키에 쓸 오디오 샘플 루프로 .wav 오디오 파일 이름 셀 배열을 이 데모의 두 번째 호출 인자 `wavfilenames`로 지정할 수 있어요. 선택 인자 첫 번째 `wavfilename`은 가상 턴테이블에서 재생할 .wav 오디오 파일 이름을 정해요.

키와 의미는 이래요. ESCape는 데모 종료, 스페이스는 턴테이블 음소거/해제, 왼쪽 SHIFT는 키를 누르고 있는 동안 일시 음소거, `r`은 턴테이블 회전 스크래치 제어와 선형 스크래치 제어 전환이에요. 아무 키나 누르면 연결된 소리 샘플 루프를 한 번 재생하고, 아무 키와 왼쪽 ALT를 함께 누르면 연결된 샘플 루프를 계속 반복 재생하며, 아무 키와 오른쪽 SHIFT를 함께 누르면 샘플 루프의 계속 반복 재생을 멈춰요.

마우스 커서가 턴테이블 안에 있을 때 마우스 키나 터치 태블릿을 누르거나, 턴테이블 안 터치스크린을 손가락으로 만지면 턴테이블을 수동으로 "스크래치" 제어해요. 그렇지 않으면 턴테이블은 저절로 돌아요. Griffin PowerMate 노브나 호환 입력 장치가 연결돼 있으면 그 다이얼로 가상 턴테이블을 돌려 더 만족스러운 스크래칭 경험을 얻을 수 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/TurnTableDemo.m`이에요.

[역주] 원문의 "Continous"는 Continuous의 오타로 보여요.
