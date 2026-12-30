# KbName — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbName
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbName — 키코드와 키 이름 서로 바꾸기](../../docs/PsychBasic/KbName.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
kbNameResult = KbName(arg)
```

`KbName`은 `KbCheck` 스타일의 키코드(key codes)와 키 이름(key names) 사이를 상호 변환합니다.

- `arg`가 키 레이블(key label)을 지정하는 문자열이면, `KbName`은 해당 키의 키코드를 반환합니다. 일부 운영체제와 키보드에서는 하나의 키 레이블에 여러 키가 할당되어 있을 수 있으므로, 반환되는 키코드는 단일 고유 키코드가 아니라 여러 키코드로 이루어진 벡터일 수 있습니다.
- `arg`가 키코드이면, `KbName`은 지정된 키의 레이블을 반환합니다.
- 인자를 전달하지 않으면, `KbName`은 1초 대기한 뒤 `KbCheck`를 호출합니다. 그다음 `KbCheck` 호출 시점에 눌려 있던 모든 키의 이름을 담은 셀 배열(cell array)을 반환합니다. `KbCheck` 호출 전의 1초 지연은 `KbName` 함수를 실행하기 위해 누른 `<return>` 키 입력이 감지되는 것을 방지하기 위한 것입니다.
- `arg`가 `'UnifyKeyNames'`이면, `KbName`은 내부 키 이름 지정 체계를 운영체제별 고유 체계(예전 MacOS-9 및 Windows용 Psychtoolbox에서 사용하던 체계)에서 MacOS-X 이름 지정 체계로 전환합니다. 이를 통해 모든 운영체제에서 하나의 공통 이름 체계를 사용할 수 있어 스크립트의 이식성이 높아집니다. 새 실험 스크립트의 시작 부분에 `KbName('UnifyKeyNames');`를 호출하는 것을 권장합니다.
  **주의 (CAUTION):** 이 기능에는 버그가 있을 수 있습니다. 버그를 발견하면 보고하거나 직접 수정해 주시기 바랍니다.
- `arg`가 `'KeyNames'`이면, `KbName`은 모든 키코드→키 이름 매핑 표를 출력합니다.
- `arg`가 `'KeyNamesOSX'`이면, `KbName`은 MacOS-X용 모든 키코드→키 이름 매핑 표를 출력합니다.
- `arg`가 `'KeyNamesOS9'`이면, `KbName`은 MacOS-9용 모든 키코드→키 이름 매핑 표를 출력합니다.
- `arg`가 `'KeyNamesWindows'`이면, `KbName`은 M$-Windows용 모든 키코드→키 이름 매핑 표를 출력합니다.
- `arg`가 `'KeyNamesLinux'`이면, `KbName`은 GNU/Linux, X11용 모든 키코드→키 이름 매핑 표를 출력합니다.

`KbName`은 문자(characters)가 아니라 키(keys)를 다룹니다. 키, 문자, 키코드에 대한 설명은 `KbCheck` 도움말을 참고합니다.

`KbName`은 항상 미국(US) 키보드 배열을 가정한다는 점에 유의합니다. 운영체제에서 키보드 배열 설정을 변경해도 아무런 영향이 없습니다. 비미국 배열 키보드(예: 독일어 키보드 배열)가 연결되어 있으면 특정 키가 일치하지 않을 수 있습니다. 예를 들어 독일어 키보드에서는 미국 키보드와 비교해 `'Y'` 키와 `'Z'` 키의 위치가 서로 바뀌어 있으므로, `'Y'` 키는 `'Z'` 키로, `'Z'` 키는 `'Y'` 키로 보고됩니다.

표준 문자 집합은 존재하지만 표준 키 이름은 존재하지 않습니다. `KbName`이 따르는 관례는 키에 인쇄된 주(primary) 키 레이블로 키 이름을 정하는 것입니다. 예를 들어 `"]}"` 키는 `"]"`가 주 키 레이블이고 `"}"`가 Shift를 누른 기능(shifted key function)이므로 `"]"`로 명명됩니다. `"5"`처럼 두 개의 키에 동시에 나타나는 레이블의 경우, `"5"`는 숫자 키패드(numeric keypad)의 `"5"` 키를 가리키고 `"5%"`는 QWERTY 자판의 `"5"` 키를 가리킵니다. 여기서 `"5"`는 키의 주 레이블을 지정하고, Shift 레이블인 `"%"`가 사양을 보완하여 키패드의 `"5"`와 구분합니다. 문자 집합으로 표현되지 않는 기호가 인쇄된 키에는 해당 기호나 키 기능을 설명하는 이름이 부여됩니다(예: 스페이스 바는 `"space"`, 애플 키는 `"apple"`). 일부 키보드에는 키보드 상의 위치로만 구분되는 동일 레이블 키(예: 왼쪽 및 오른쪽 Shift 키)가 있습니다. Windows 95보다 최신 Windows 운영체제는 이러한 키를 구분할 수 있습니다. 이런 키에 이름을 붙일 때는 키 레이블 앞에 `"left_"` 또는 `"right_"`를 붙여 키 이름을 만듭니다. 예를 들어 왼쪽 Shift 키는 `"left_shift"`라고 부릅니다.

컴퓨터마다 다르고 알아보기 어려운 키코드 대신 키 레이블을 사용하는 `KbName`을 활용하면 스크립트의 가독성과 이식성을 높일 수 있습니다.

예를 들어 다음과 같이 작성합니다.

```matlab
yesKeys = KbName('return');
[a,b,keyCode] = KbCheck;
if any(keyCode(yesKeys))
  ...
end;
```

Linux, OS X, Windows 버전의 `KbCheck`는 서로 다른 키코드를 반환합니다. `KbName`을 사용하면 이러한 차이를 대부분 극복할 수 있지만 몇 가지 복잡한 점이 남아 있습니다.

대부분의 키 이름은 운영체제 간에 공유되지만 전부는 아닙니다. 일부 키 이름은 Windows에서만 사용되고, 다른 키 이름은 OSX나 Linux에서만 사용됩니다. 모든 플랫폼에 공통인 키 이름과 각 플랫폼에만 고유한 키 이름 목록은 `KbName.m` 본문의 주석을 참고합니다.

실험 스크립트 상단에 `KbName('UnifyKeyNames');` 명령을 추가하면 `KbName`은 대부분 공유되는 이름 매핑을 사용하려고 시도합니다. 최소한 방향키(cursor keys), 기능키(function keys) 같은 특수 키의 이름은 운영체제 간에 공유됩니다.

사용 중인 컴퓨터는 동일한 이름의 키를 구분할 수도 있습니다(예: 왼쪽과 오른쪽 Shift 키, 또는 주 키보드의 `"enter"` 키와 숫자 키패드의 enter 키). 이 중 어떤 키를 구분할 수 있는지는 운영체제에 따라 다릅니다. 자세한 내용은 `KbName.m` 본문의 주석을 참고합니다.

역사적으로 각 운영체제가 서로 다른 키코드를 사용한 이유는 서로 다른 종류의 키보드를 사용했기 때문입니다(Windows는 PS/2, OS 9는 ADB, OS 9·Windows·OSX는 USB). OS X의 `KbCheck`는 USB 키코드를 반환합니다.

---

### 관련 항목 (See also)

`KbCheck`, `KbDemo`, `KbWait`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbName.m`
