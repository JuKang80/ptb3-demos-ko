# HoritaTitler('Write') — 지정 위치에 텍스트·숫자 쓰기

- 원문: https://psychtoolbox.org/docs/HoritaTitler
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`HoritaTitler('Write' [, 'text', row, column])`
`HoritaTitler('Write' [, number, row, column])`

화면의 지정 위치에 텍스트나 숫자를 써요. 위치는 001(왼쪽 위)부터 180(오른쪽 아래)까지 번호가 매겨져 있고, 전체 9행 20열을 쓸 수 있어요.

텍스트는 자동으로 대문자로 변환돼요. 숫자는 mat2str(number)로 double 클래스에서 string 클래스로 변환돼요. row/column을 생략하거나 비워 두면 기본값으로 1행/1열에 써요.
[역주] 원문은 column을 한 곳에서 "colum"으로 적었어요. text나 number를 생략하면 지정 위치에 빈 공백이 들어가요.
[역주] 원문은 숫자 쪽 설명에서 position을 "porition"으로 적었어요. 텍스트가 한 행에 들어가지 않으면 잘려요.
