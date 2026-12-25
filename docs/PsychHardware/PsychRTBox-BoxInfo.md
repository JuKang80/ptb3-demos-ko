# PsychRTBox('BoxInfo') — 박스 정보 구조체

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`devinfo = PsychRTBox('BoxInfo' [, handle] [, newdevinfo]);`

RTBox `handle`의 현재 상태와 파라미터 설정에 관한 모든 정보를 담은 구조체 `devinfo`를 돌려줘요. 선택적으로 `newdevinfo`로 업데이트된 파라미터가 든 새 구조체를 설정할 수도 있어요. 이 함수는 주로 드라이버 자체를 디버깅하고 벤치마크할 때 유용해요. `devinfo`에 든 정보 대부분은 사용자 목적에는 쓸모가 없을 거라고 해요.
