# PsychRTBox('SyncConstraints') — 동기화 제약 설정

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[oldmaxDurationSecs, oldgoodEnoughSecs, oldrequiredSecs, oldsyncMethod] = PsychRTBox('SyncConstraints'[, maxDurationSecs][, goodEnoughSecs][, requiredSecs][, syncMethod]);`

PsychRTBox('SyncClocks') 호출 때 적용할 제약을 바꿔요. 선택적으로 이전 설정을 돌려줘요.

`maxDurationSecs`는 'SyncClocks' 호출을 최대 주어진 초 수까지로 제한해요. 보정은 늦어도 그 시간이 지나면 중단되고, 성공하지 못한 경우에는 오류 메시지와 함께 중단돼요. 기본값으로 시간은 0.5초로 제한돼요.

`goodEnoughSecs`는 결과가 최대 `goodEnoughSecs` 오차보다 정확하면 `maxDurationSecs`가 지나기 전에 보정을 끝내게 해요. 기본값은 0초라서 보정은 항상 `maxDurationSecs`만큼 걸려요.

`requiredSecs`는 불확실성이 최대 `requiredSecs`인 샘플만 보정에 쓰게 해요. `maxDurationSecs` 안에 요구 정밀도의 샘플을 하나도 얻지 못하면 호출이 오류로 실패하며, 시스템 설정이 요구하는 타이밍 정밀도를 제공하지 못함을 알려요. 기본값으로 최소 요구 정밀도는 0.0013초, 즉 최대 1.3밀리초 오차를 허용해요.

`syncMethod`는 사용할 동기화 방법을 골라요. 방법 0(prewrite sync), 방법 1(postwrite sync), 방법 2(average) 중 하나예요. 방법 차이를 알려면 이 파일 소스 코드의 `syncClocks` 서브루틴을 보라고 해요. 세 방법 모두 튼튼하고 돌려주는 신뢰 구간 안에서 정확하며 보통 1밀리초보다 좋아요. 지금까지는 방법 1이 테스트 설정에서 가장 좋은 결과를 내서 현재 드라이버 릴리스의 기본값이에요. 다만 방법 0이 조금 더 나은지, 기본값을 바꿀 가치가 있는지는 아직 평가 중이라고 해요.

[역주] 원문은 "unsuccessfull"로 unsuccessful의 오타를 적어요.
