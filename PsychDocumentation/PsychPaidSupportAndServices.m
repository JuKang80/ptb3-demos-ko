function PsychPaidSupportAndServices(mininag)
%
% Psychtoolbox에 관한 유료 지원이나 사용자 맞춤 기능 개발이 필요하거나, Psychtoolbox 테마의 커피 머그컵, 가방, 셔츠를
% 구매하고 싶다면 다음 웹사이트에서 해당 서비스를 제공합니다:
%
% https://www.psychtoolbox.net
%
% 사용자 포럼이나 GitHub 이슈 트래커에서 유료 지원을 받으려면 "become a member" 섹션에서
% "Psychtoolbox support membership"을 구매하세요:
%
% https://www.psychtoolbox.net/#service
%
% 1. 구매의 일환으로 "Order Id" 또는 "Order no.", 그리고 "License key"가 인쇄된 문서, 즉 인보이스를 받게
%    됩니다.
%
% 2. 다음으로 Octave나 Matlab에서 *바로 이* 함수 PsychPaidSupportAndServices를 실행할 수 있습니다. 이
%    함수는 유료 지원이 필요한지, 그리고 커뮤니티 회원임을 증명할 활성 라이선스 키가 있는지 물어봅니다. 예를 선택하려면 "y"라고 답하세요.
%
% 3. 그런 다음 함수가 "Order Id"와 "License key"에 대해 물어봅니다. 1단계에서 받은 정보를 입력하세요.
%
% 4. 함수는 문자와 숫자로 이루어진 문자열인 "authentication token"을 출력합니다. 이제 Psychtoolbox 사용자 포럼
%    (https://psychtoolbox.discourse.group)에 질문을 게시하거나, GitHub 이슈 트래커
%    (https://github.com/Psychtoolbox-3/Psychtoolbox-3/issues)에 버그 및 기능 요청을 위한 새 이슈를 열 수 있습니다.
%
%    포럼 질문이나 GitHub 이슈에 "authentication token"을 추가하세요. 그러면 귀하의 질문이나 이슈에 유료 지원을
%    받을 자격이 있음을 저희에게 증명할 수 있습니다. 라이선스 키의 최초 활성화에는 결제 수령일로부터 5-10일이 걸릴 수 있으므로,
%    "집에 이미 불이 붙은" 마지막 순간에 유료 지원을 구매하지 말고 화재 보험을 들 때처럼 미리 구매하세요.
%
%
% Psychtoolbox에 자금 지원이 필요한 이유에 대한 더 자세한 배경 정보를 보려면 계속 읽으세요:
%
% Psychtoolbox 자체의 지속적인 개발, 개선, 유지 관리 및 지원, 그리고 Psychtoolbox와 다른 신경과학 툴킷(예:
% PsychoPy)이 결정적으로 의존하는 다양한 오픈 소스 소프트웨어 구성 요소의 개선, 나아가 까다로운 자극 및 데이터 수집 패러다임을 위한
% 가장 강력하고 최고 품질의 기반으로서 Linux 운영 체제의 개선에는 매우 능력 있고 높은 집중력을 갖춘 인력의 많은 작업이 필요합니다.
%
% 이 작업은 현재(2006년~현재) 대부분 Mario Kleiner가 수행하고 있으며, 그는 현재 독일 튀빙겐에 있는
% Medical Innovations Incubator GmbH(MII)에 고용되어 이 작업을 하고 있습니다
% (https://www.mi-incubator.com). MII는 튀빙겐에 있는 의료 혁신을 위한 비영리 재단
% (http://www.mi-foundation.org)이 100% 소유합니다.
%
% Mario의 작업에 자금을 지원하고 그가 이 일을 수행할 수 있는 자원을 제공하기 위해 MII는 Psychtoolbox와 신경과학을 위한
% Linux 활용에 관한 다양한 유형의 유료 서비스를 제공하며, 그중에는 "유료 지원이 포함된 Psychtoolbox 커뮤니티 멤버십"이 있습니다.
%
% 이제 여러분의 실험실은 1년에 한 번 적당한 비용으로 이러한 커뮤니티 멤버십을 구매하여 Psychtoolbox의 지속 가능성, 유지 관리 및
% 지속적인 개선에 재정적으로 기여할 수 있습니다. 이 멤버십을 통해 Psychtoolbox의 효율적인 사용에 관한 질문,
% Psychtoolbox 사용 중 발생할 수 있는 문제 해결에 관한 질문, 발생할 수 있는 버그 수정, 기능 요청에 대해 유료 지원을 받을 수
% 있습니다. MII는 유료 기능 개발 및 기타 상용 서비스도 제공합니다.
%
% 상용 개발 서비스 제공 및 유료 지원이 포함된 커뮤니티 멤버십에 관한 내용은 MII가 운영하는 다음 웹사이트를 방문하세요.
%
%
% https://www.psychtoolbox.net
%
%
% 멤버십을 통해 향후 기능 개발에 관해 개발자에게 여러분의 의견을 전달할 수 있으며, 공개 Psychtoolbox 사용자 포럼과 GitHub
% 이슈 트래커에서 우선적인 대우를 받을 수 있습니다. 멤버십 비용으로 발생한 여유 수입 중 여러분이 개별적으로 요청한 유료 요청을 처리하는 데
% 사용되지 않는 부분은 Psychtoolbox와 그 생태계의 일반 개발 및 유지 관리에 사용됩니다. 즉, 이는 Psychtoolbox가
% 앞으로도 오랫동안 유지되고 좋은 상태를 유지할 수 있도록 하는 보험과 같은 역할을 합니다.
%
% 분명히 말하면, Psychtoolbox 자체는 계속 오픈 소스 소프트웨어로 남습니다. 충분히 높은 품질의 코드와 아이디어를 기여할 수 있고
% 기여할 의사가 있는 사람은 누구나 오픈 소스 코드, 공개 커뮤니티 웹사이트 및 Wiki(http://psychtoolbox.org), 그리고 공개
% 커뮤니티 포럼(https://psychtoolbox.discourse.group)에 참여하여 문서에 기여하고 서로 도울 수 있습니다.
%
% 개발자의 지원은 유료 커뮤니티 멤버에게만 제공됩니다.
%
% 참여와 지원에 감사드립니다!
%

% 일부 호출자(예: PsychtoolboxPostInstallRoutine)가 요청한 짧은 광고입니다.
if exist('mininag', 'var') && (mininag > 0)
    fprintf('\n');

    % 오류 핸들러에서 호출된 경우 mininag 2, 일반 설정 코드에서 호출된 경우 mininag 1:
    if mininag == 2
        fprintf('NOTE: You may want to acquire paid support for future issues like this.\n');
    else
        fprintf('IMPORTANT NEWS:\n\n');
        fprintf('You can now financially contribute to Psychtoolbox sustainability, upkeep and continued\n');
        fprintf('improvement by buying a paid support membership, which provides some paid support\n');
        fprintf('for questions regarding its use, or issues you may have with it. We also offer paid\n');
        fprintf('feature development and other useful commercial services.\n');
    end

    fprintf('Please type ''PsychPaidSupportAndServices'' to learn more.\n');
    fprintf('\n\n');

    if mininag == 1
    end

    return;
end

% 아니요, 사용자가 정보를 요청해 실행한 안내입니다:
try
    fid = fopen([PsychtoolboxConfigDir 'welcomemsgdone'], 'w');
    fclose(fid);
catch
end

more on;
help PsychPaidSupportAndServices;
more off;

% 사용자가 지원 요청을 제출하려는지 확인합니다:
fprintf('\n\n');

answer = '';
while length(answer)~=1 || ~ismember(answer, ['y', 'n'])
    answer = strtrim(input('Do you need paid support now and have an active license key [y/n]? ', 's'));
end

if ~strcmpi(answer, 'y')
    fprintf('A paid support membership can be bought as described above. Bye.\n');
    return;
end

% 좋습니다, 소중한 커뮤니티 구성원이 지금 지원을 요청하고 있습니다. 다음 과정을 안내하세요:
orderId = '';
while isempty(orderId)
    fprintf('\nThe Order Id is on the invoice you received, as "Order no." between the invoice\n');
    fprintf('number and the customer number.\n\n');

    orderId = strtrim(upper(input('Please enter the Order Id of your license, or just ENTER if you can not find it: ', 's')));
    if length(orderId) ~= 8 || ~all(isstrprop(orderId, 'alphanum'))
        fprintf('\nOrder Id seems to be invalid: It must be 8 letters or numbers, e.g., XS92UVY3\n');
        orderId = '';
    end

    if isempty(orderId)
        fprintf('\nIf you can not find the Order Id, i can also just use the first 8 characters of\n');
        fprintf('your license key. This poses a mildly higher risk of somebody guessing your key\n');
        fprintf('and abusing your community membership to their advantage, or of other mixups.\n\n');
        if lower(input('Do you want me to use the license key instead [y/n]? ', 's')) == 'y'
            break;
        end
    end
end

% 두 번째 구성 요소로 날짜와 시간 문자열을 가져옵니다:
requestTimeDate = sprintf('%i', round(clock));

licenseKey = '';
while isempty(licenseKey)
    licenseKey = strtrim(upper(input('Please enter the license key: ', 's')));
    if length(licenseKey) ~= 35 || ~all(isstrprop(licenseKey([1:5, 7:11, 13:17, 19:23, 25:29, 31:35]), 'alphanum')) || ~strcmp(licenseKey([6, 12, 18, 24, 30]), '-----')
        fprintf('The license key seems to be invalid: It must be 30 letters or numbers in dash separated groups of five, e.g.,\n');
        fprintf('2BQR7-R5ZQP-SA36G-RAVDJ-ABZBM-PKKFJ\n\n');
        licenseKey = '';
    end
end

% 사용자가 라이선스 키의 처음 8개 문자를 orderId로 사용하기를 원하나요?
if isempty(orderId)
    orderId = licenseKey(1:8);
end

% 해시할 문자열을 조립합니다:
publicString = [orderId '-' requestTimeDate];
hashSrcString = [publicString '-' licenseKey];

% SHA-256으로 해시합니다:
% fprintf('\nThe following string will be SHA-256 hashed: %s\n\n', hashSrcString);
hashString = computeSHA256(hashSrcString);

% 사용자 포럼, 이슈 트래커 등에 공개적으로 게시할 최종 토큰을 조립합니다:
authToken = [publicString ':' hashString];
fprintf('\n\nPlease add the following string to your request when\n');
fprintf('asking for support on the Psychtoolbox user forum\n');
fprintf('[ https://psychtoolbox.discourse.group ]\n');
fprintf('or on the Psychtoolbox-3 GitHub issue tracker\n');
fprintf('[ https://github.com/Psychtoolbox-3/Psychtoolbox-3/issues ]\n');
fprintf('to prove that you are eligible for paid support:\n');
fprintf('========================================================================================\n\n');
fprintf('%s\n\n', authToken);
fprintf('========================================================================================\n\n');

% 위 항목에 대한 검증 코드:
if 0
    % 조각으로 분해합니다:
    eOrderId = authToken(1:8)
    epublicStringHashSep = strfind(authToken, ':');
    epublicString = authToken(1:epublicStringHashSep-1)
    ehashString = authToken(epublicStringHashSep+1:end)
    % 여기서는 eOrderId를 사용해 DB에서 licenseKey를 조회합니다. 그런 다음 해시할 원본 문자열을 다시 조립합니다:
    ehashSrcString = [epublicString '-' licenseKey]
    % 해시한 다음, 로컬 해시를 공개된 authToken에 제공된 해시와 비교합니다:
    bingo = strcmp(ehashString, computeSHA256(ehashSrcString))
end

return;

% 내장 SHA-256 구현입니다. PsychComputeSHA(msg, '256')와 동일하지만,
% PsychPaidSupportAndServices()를 자체 완결적으로 만들기 위해 여기에 내장했습니다.
function rethash = computeSHA256(msg)
    shaId = '256';
    if exist('hash', 'builtin')
        % Octave 내장 함수
        rethash = hash(['SHA' shaId], msg);
    else
        md = javaMethod('getInstance', 'java.security.MessageDigest', ['SHA-' shaId]);
        rethash = sprintf('%2.2x', typecast(md.digest(uint8(msg)), 'uint8')');
    end
return;
