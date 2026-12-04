Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.34])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8925.1796393233384709240
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 06:07:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=nZceY5pp;
 spf=pass (domain: siemens.com, ip: 52.101.66.34, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdctTl3ioXEoTez/JErN87lRIwDJosK+btbuCCaqAvAqknwEWQB2aiZrWrR9RX0MKdes2VJ7EefX5bCbqwcP5XOogiRxZUggZCM4tCoQsJSzNacEAjTcsUu2HYboM4CHfG1JMqDtQFObRwjrDjwhw9NKXM87T2hdrnpvyanrnYNIeZzmFdI5YLvo88WYgmwd4iiLT2ptXkk7otbzQWAMXr5N5OE9GAi2yd0MJge8fqJBEdIsrxg+mQIhBGCqnzLZQiwPoJmHHJgR6VWtYJilN5Bh0r/YxolVbAXcX/AoKFKI0Ku4ENU/GzupkoFber4XTmhxw6/a/zoE6Jj6iQ2PEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=usdVSjOgTRje9SiLcpgOliQxs0vGW0tJKHr8ZWileuA=;
 b=E+P9DSWT7lgAq+vttcVpg/+ItPeN5ovEV0MOtQAFmujX/vJwWQTMsp2r1LOvoZEgMuPrdKwvbJfc2gDuuXMWc/ey8eMsljEM7tdTkJa+27Qq/2vW84r6pextGdtBXk/NzY1IGoEyhZ+jgvPs89mMH0vK/lkaG5JxvCmVIOrGgoGzN1VmSzS7y0sewPFHL0jlw1QUs+HnGM/+FZldMiBYthjLWtaQAgDB9GOGfSFJqWAK/mY4tmv+TXhsQeSYQGbgIEbwwboZ+KaSYfliThj5YwaNzT5e5WJUmZu6rPSmU526v06f+XJ6wicATIUHmC26JWL+QN/e+sctXhi5gUQRDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=usdVSjOgTRje9SiLcpgOliQxs0vGW0tJKHr8ZWileuA=;
 b=nZceY5ppGT7hlTrifz+8lJQsw4NgwsbbiAlGXVuDbfXWgE6NEJH2J80ljaNRucnYUI/LPlEY6D1pLwNqEK7/axSJOO7KBg85f59iCjdcPL8hdIojPd8QVLxiLe8599GdW/rVlsxBb0NlvMO00ad/BsNj9Bf1bKMHqL2cIGMpJqb81nqGARdUrmZg0nFHsp5b0ZZ4wK0efej5pU/ZgTLEv1VRKOnWHSNKjlH9FAohZbfE/RwMouI6nH+qk/8ExtXy/Sho1pLt8If/VVzBx+nVCzn10tqIyXKuWscASKl5iZRyPEuCrpkD7GBxiftXnf9bKmHKWa9nyWk4IMqMWIKGJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DBAPR10MB4041.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:1c2::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 14:07:10 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 14:07:10 +0000
Message-ID: <2b34a48c-5f3b-4bb1-9a4e-c00727b54b54@siemens.com>
Date: Fri, 4 Dec 2026 15:07:09 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: cip-dev <cip-dev@lists.cip-project.org>
Subject: [isar-cip-core][PATCH] scripts/update-linux-cip: Improve version
 sorting
Content-Language: en-US
Cc: "Prusty, Badrikesh (FT FDS CES LX PBU 2)" <badrikesh.prusty@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0081.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DBAPR10MB4041:EE_
X-MS-Office365-Filtering-Correlation-Id: be86b5bb-f36a-46b0-4ac0-08df520fe352
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|10067099003|261026121527099003|56012099006|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261028144727099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 9jSuNiOBBPkp0hzrN0kkbbDC4kxGUH+ReFWsVNg6SzNh1mNvAagxfuFJHu+OwkhoeHYrmtHuzpTgR2td70chfQKwdkFNgKMz8ORLuSSxl9dcEHsjKaWL23ss8Cz0Uw+BzXx4ZcuLQCaUKa2Tw/Qae5wifrPrvjhDIhzajx+C9nKNMpcWWxy+4gqqnADIrXZRiwOpq9J0ioLo2dwdTH42ycf9NeoJkv6LTLa9s+KnNoD860lV64UNap1vh1qyygmebpR8nyq1v3udDs48QvAaqVCj0An6q8Y7q1KMmQSFim+vxd0WMf9Nhqmab8W67L/pTYEKBYeuOmFHF5Nqfd/Exg5/fVvNZCpJcrlJLM+b/unESjvyppVQqWyow6+VGArX4FP7TmTDpDhrzcREfgrgMIWlCMUGuAuzXH0ey/gBwTnkg9zHyOTFiKSQxSVgrnOb5+nlqUttaHKUYOtfW6ncELTIdE3Rl/Wk0XOzrsECeStqz2Q1UaTUPdCOisJTF1h6Qfj7eZEBVcsW2XzUFb/PwvvwqyOKnd+IbC4IC/qLF5IR1m4WmhfETB89zCdPIis7ty+y48pbamMW82HH77KgLHF/M09M/SoQxGseZfwIBCyxuznOmmP0qCe7u8ikoKsEvZh+VrHubSCljnQq4oI0VXFyS3zhLS5RMwr5S/FvtY4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(18002099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGVEWWhWb2llR2o5bTNDZDZlWXlYTDdMaE9uaWZsYWUwR0hyOVphaFB2R09v?=
 =?utf-8?B?bGp0SkZGdUFEbTdSaGZkd255dFMzS1liaGlVVy9ienZGVm1SNllENzBqVnRn?=
 =?utf-8?B?b0tDNzNOMzBnTGxnQ3lNT0RxMEJsTmxlU0g5TmVsTFYyWjhlSm5pMzdOdGV6?=
 =?utf-8?B?SlAwU1VqV3hySzdvQmFOdVNZbDBmZ1lUdGJBZDZidytxbnNvTndITFoxY2E0?=
 =?utf-8?B?RzlNb2wxd0luamJiWS95Q2w3dytNWXU4YXNjTkoySHRrWHZuMExBN1BPV1JU?=
 =?utf-8?B?blpJTGFoSzlJemlJbG8xZ1pKQnByMU5Ja0x4NU54ZGU0OWVna1RJT0hDYUxr?=
 =?utf-8?B?ek8vT2RSZUw4b3QxQlN4WkZRVE51aTErbENEV2p2cUp0U2JDb0d2NDhVY1JG?=
 =?utf-8?B?NnNaR25FZ3ZrQkhMVmE1amNSbGFiY3VXUFFiZmxRd2k1UXpGVVNBTlhzRDJO?=
 =?utf-8?B?Q0s0TEFsWG5WME1kMFE5MWRHUHcrM1ZseFNqb2xORGxnajdSVTVTR3dMYjVz?=
 =?utf-8?B?MDFGaWJuY280WVNJR3A1L3krNVFvNVZiQm9CQ0JwMloxc2ZUVFd6bkd4THgw?=
 =?utf-8?B?WEJNcmhNeHB3Mi9CeTFrZFh5c1JFTHhoemtocW84ako1T2s4dk1Qam5xSG94?=
 =?utf-8?B?Z0wwU0dYemx4UW1OeWxUUzRwOHhMRjFKVnhiaHBGYU1VLzZGNGdCQzlodVND?=
 =?utf-8?B?cnZIRlY0QjdNUEpOVmM3YnBJeUhhNGtWbWo2Mm9kaVBTck5tbHloeXNKUUZo?=
 =?utf-8?B?K1luemhUR2F6WU1CY1hhMnQ2MjhkMWk5akZKb1k1SjBIN0RkSDlFc2xQcmI2?=
 =?utf-8?B?OVhCNkY0b3RZQUNDZ0RRSXhQMkIxSnBSU243SEFlMzVrejlsNnUvUzBqd1NV?=
 =?utf-8?B?ZFh6NEViS0kybFo0U0Ezb3E0a2NtK2hSbm45dlpvU0VBbDYxTlBDeUxwYWlD?=
 =?utf-8?B?TEJkbHRSdlZXZ216ZzJnMXpqTUxNMHgzY3BoZ1RBbE00UnR4dW5HT1ZURi9H?=
 =?utf-8?B?VnI1Wjl2Q1Nvcm4xVlNBWDY2TFhQNDRkVnVYTnN1OEQrcCtCUHhoRE5DaUJL?=
 =?utf-8?B?TWF4dE1HZWNIUVkwTm1DU2RqT05EVGxBemV0QThudFhTWXNmMnRFRU5QVFl1?=
 =?utf-8?B?UFdBdjE2QUoxQXRsUlVoYnh2Y054eUZicVpxdCtFL1VnV1BUeFR2MWdRQmhU?=
 =?utf-8?B?K2hVUHRyRGNRSTNsQXZicHBsN2R4cGpzazQ1cm9hUllKZW5GYTBib3kzMFRK?=
 =?utf-8?B?a3BPYjRvTno1L0x0UmIwcmdhcENxRmVGZjRpUG1lMVdXblQxVU1mNE80aDho?=
 =?utf-8?B?VjdqVW1HN2RLWHhRbmlSeGlEamIvQlFpNFlaOHlLVVFtS3NXYjZVYkFZRVB2?=
 =?utf-8?B?RllTYzZmaEk5Qk1WRFZqckN2Tks1SmRvcVdVV3REaFRyRUNaWC92STlQSS9S?=
 =?utf-8?B?NnZzSUY4RllJUktFbnZhdWNCQlZURmhRN2FiR2hhby9yUjZyNlRsVklZQlp1?=
 =?utf-8?B?dlFDdm1PN1MxQ1l4dHF5NVhEMUNTeWhrUFhWREloQXFPQmpTdjVqVFdTVDNu?=
 =?utf-8?B?TXlVc1l3YlluRFJROHVaRnEyZnpxLy95cnhWNXhEdnFrV3VYd0IrSHRYekc1?=
 =?utf-8?B?am8wam5SV2R5dE1WV1NXb01YczJuQk1wSU14eEtZWE1Fc0ZCWlM4NEdDY1Vv?=
 =?utf-8?B?YmRnZXZOMVlGeG9SSi9RN09hQmluaXRqd2R3K2xkMzJjNDBya25vTk1lR2VV?=
 =?utf-8?B?T3Q4MUs4RndpbDZjNEtWa1RWdmxtL2xlVXNjZWVSSDBFOXpJWmVxTUE5aXly?=
 =?utf-8?B?Q3RwT2Q3czI1UXlmeEN6K3JTUTJNcUFnZzA0N0crcXR5QlBnS3dBa1phMTBB?=
 =?utf-8?B?dmRiaTNJWURDQUZSV2Fyako3R3FmMzcwYU5MRFR5TGVtaXpJNTg1SXkzYUY1?=
 =?utf-8?B?QkFHanZEQ3lMYnNFUExXajd2VC9kY1hNM3g5L0p3ams4L0Ixb1hiUnplNWxm?=
 =?utf-8?B?NWRkOGlzekw3U1BCaUNvdWt4SHJIU1ZnVEZXaEhjb2dLSm5FWWw4SnhDenEy?=
 =?utf-8?B?OTRVVW9ZQzhiWlVrZncvOVd2VU5ZOGZEb0VQeTZUeTJjWXFKd2JVdFRRRnI1?=
 =?utf-8?B?Y2poeUxTTXRVWXlRb1JHUnUvdDFOL2ZoeDJ0UnU2SU5WNHlZNXhaZTdYNXJ0?=
 =?utf-8?B?WGh0ald1aE50NmRPWmFSSjhIWWZKOURpUU1MWWRTaXNXcVFneUxuM0pUSDNx?=
 =?utf-8?B?SmswTVpsZ3RKUU13UUVRV1Z6Nk8yUmVNTVJOb1I4VitBMEwvWUY3TUNyMGx6?=
 =?utf-8?B?azBOaWlJejBKQ3VmWlhwNzlmTlVXTlZ4SERadkVvNXlSeXpqSmVKQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be86b5bb-f36a-46b0-4ac0-08df520fe352
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:07:10.2455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vEIehZij5QP+54Ncyk0E/y6iDs+8UWq2mV7sMhdi7AMPZ10oOLy/xy5dTnW2mQW3fanl9OkpKfWZ8ELYG57b/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR10MB4041
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 14:07:14 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25309

From: Jan Kiszka <jan.kiszka@siemens.com>

Sort the complete archive name by version so that the bogus
v6.12.118-cip136 release is not winning over actual newer release.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---
 scripts/update-linux-cip.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/update-linux-cip.sh b/scripts/update-linux-cip.sh
index 5ceb7c69..71868daf 100755
--- a/scripts/update-linux-cip.sh
+++ b/scripts/update-linux-cip.sh
@@ -38,7 +38,7 @@ for MAJOR_VERSION in 4.4 4.19 5.10 6.1 6.12; do
 		exit 1
 	fi
 
-	LAST_ENTRY=$(grep "cip[0-9]\+\.tar\.xz" sha256sums.asc | sort -t p -k 3n | tail -1)
+	LAST_ENTRY=$(grep "cip[0-9]\+\.tar\.xz" sha256sums.asc | sort -k 2 -V | tail -1)
 	VERSION=${LAST_ENTRY/*linux-cip-/}
 	VERSION=${VERSION/.tar.xz/}
 	RECIPE_FILE=linux-cip_${VERSION}.bb
@@ -56,7 +56,7 @@ for MAJOR_VERSION in 4.4 4.19 5.10 6.1 6.12; do
 	fi
 
 	if [ "${MAJOR_VERSION}" != "6.12" ]; then
-		LAST_ENTRY=$(grep "rt[0-9]\+\.tar\.xz" sha256sums.asc | sort -t p -k 3n | tail -1)
+		LAST_ENTRY=$(grep "rt[0-9]\+\.tar\.xz" sha256sums.asc | sort -k 2 -V | tail -1)
 		VERSION=${LAST_ENTRY/*linux-cip-/}
 		VERSION=${VERSION/.tar.xz/}
 		RECIPE_FILE=linux-cip-rt_${VERSION}.bb
-- 
2.47.3
