Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24383.1796919033455035961
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:10:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=BfjJI6U0;
 spf=pass (domain: siemens.com, ip: 52.101.65.4, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sk8fr/ZAfvrsnG4KSHukitYcS50S59/4Z4a0qQEgcjFFh2SB8ZjZuurWemOaprPmIYPEwgbvw6WdREgN6o5hJKHjSwNnFhtm4eO21hXxjPy1fI/pIsPeWNT/wXfownyG7rl2lfTVqFKX+vbjcP3CWIStShxca7k8PzeC6u12ZjB++enlwcB9t9LzZi3TEj6+chzKy45uGn2ETtBnUC7Ws1qKl1ad3hMmCvgjbXiuKQWegUJAy2mU38rx8k3L/I1Htt36oXFeUmdc9Vti7UqKwOM93oQ6j+MWcFMebzrN3jKSUK5L+TRtwQLtxFqsOz6ohKbiUDM2X2A1Pd3DbbaLAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Olgk+iUbT8wn5fLL8K2EjpKqFx7jxP4CF73vYUkDLQs=;
 b=kJZW348Q7JZ+tM/vVI9TmpLyOcLFXGOU1FbP0TZtH7wYqgIr/kQlGftwN26iSlfnQWqYVbYofXjOSWeCgnTZtbTI3WERT0fMkTk14YNaCIfHid2xXElz0YtuXaAly5uhtJzjeBWhYpmGKPo7S++HoyOUdoFU43iCCUn4abG1gHx21yYBTdKirXnVVZKSh4Jzpl5WnfyqXqCKIUdArPeYZBsz9219UxU2qu0ZZJpWzAOsZrneURfGeZyrVCdTpnRgiMw3cfstk8I564KErWpXLC4kceE25X8elkQEoBS9uhZVYTW2r02RhMSGpF6M/drWbtgRWUCC8T0VMIo/UNlxUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Olgk+iUbT8wn5fLL8K2EjpKqFx7jxP4CF73vYUkDLQs=;
 b=BfjJI6U0ywD+51+eg70idboP7iiFZahAQi4U703rPzzdo5Qun8LaS/5ZjXHXQij8PK6UnZe/oHxkyVmE8DNoarONrAPBO+HR3h5Wmzul3xtGVvWY8TooGiDQrmNfkcCIP0kLxekXZOecCSMP52CJlHHBLyDbEQSKQ/12s+mJ2bSU1eboggaKhkalwQQ87yLD5uTd9ZJ2P3Bc/NEmOrlGq1qxC26ulSYMQrXDpkDj6b5fbCrh9xUWsGf4MfsBEN0VcZj3EaeZHQ5lRdmCbxJjX3QMGkrT/PaDcjgs9GzuXcrdvqbdqgwkEGc1nBmWXm1cawuZR0Dwsqn9uEepQov0WA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB8PR10MB3562.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:10:30 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:10:30 +0000
Message-ID: <f8c33072-3e09-45c3-ac82-e4ad30bb7dd7@siemens.com>
Date: Thu, 10 Dec 2026 17:10:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd
 compressed wic images
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-2-quirin.gylstorff@siemens.com>
 <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0391.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::15) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB8PR10MB3562:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f34205e-7dca-4fd1-a8df-870e4753da57
request-id: 1ef7d6c1-1e6c-472d-03c4-08df56d81c53
X-MS-Office365-Filtering-Correlation-Id: 1ef7d6c1-1e6c-472d-03c4-08df56d81c53
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|3023799007|20052099010|10067099003|55112099003|18002099003|22082099003|261102123227099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261026135527099003|261026121527099003|261021121427099003|261021133027099003|261022115727099003|261021135927099003|261021130227099003|261026130827099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: H5Oz8TAMzh3TlBMtc/3ZJttB3n2jk8yh9GLA21OaDuaDX2k0QJ6LvE3Cp/Fd8OfeBGtcMuQCACJxsSqddExPfDFKHZUoKTOtKUxUV3Xh/r9v2QvZHpFofLbK4OuRorXLkTQPrDO4gV4WEx7d4knfmw/OEErzYW9A4IpCkNevSYfr/UyhTrKOPNpq2rg0IrNEILmVreXEgWFCDQ2q6dOqbjubR5ASUQFpEMDVH9VopzezMvZ240VM7sQw6GBvDhV4i1VkUZzdY3J71cvTeIIu0JbYDiRHxHoqIa9dMKPQ5w3pAFNwCe/V0dBwZYjYcDmofRbT+aKMxrbHEPuOJpcaz4p5yvaGYRsp3MTRqyiBJF8T09LAMkgDsERjQUXdOk9DtOegmxyUZ8svQRwAe6/SBnqEf0vOD2eiUZ21+2nML5pSRRDsGFfjLT5o/VfARUWA2OhvKaAIb47BD4oBbARfOnUmX5B3/5IOt6hk2A4pzL7M+1/wUhKqu4gsVvTtJuxptMgD04gmMU3MYrYKGzhsf/12Pl+EN9i749eiddF9RN32LzJnRYuQN5cHr31QuIwWSEwE2Bwp/ezSZCnvcUQw9MUZeP6fL0S9fJ7nSQGwSKBGI+cK427KHwGW7gQpZM/YjzQ5L68+SzSBqqs0pFdKSStDIOkOXNDHgaelJjLLzu0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(20052099010)(10067099003)(55112099003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026135527099003)(261026121527099003)(261021121427099003)(261021133027099003)(261022115727099003)(261021135927099003)(261021130227099003)(261026130827099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VHRrWDROTkxuc0htWDhRcXhuRW0zS1Ztblcxb3hiY01MWndaNE1JNWZHbkxr?=
 =?utf-8?B?dlk5Z3ZvVzN5Mlc3VUE2NEFsSTMrL1JpVzk3Mnp2Q3ZpVlRKRjZSM0lKQW1V?=
 =?utf-8?B?T0pscUxmandFelpOVHdwaS9NZGRJQmtyVldZZ0k0V1dPQ2xxb2x3aExYTkF0?=
 =?utf-8?B?RWpIdm9QR0dyTTJORmNhVGdPRVhtdnpNMTByZXVxamR6Wk13dGRWY1JjRmZt?=
 =?utf-8?B?NEtwcU9oUjAxckpoN1NwSXQzVmp3Smp3ZFpUbHk3am1aWlJLbG9YclJXa09m?=
 =?utf-8?B?OE05UUIwemdncnk3T05meTU0K3pLdU1QdExmSVN0OWJlRWJYTVA1TGFRWDdl?=
 =?utf-8?B?cFU3TXNUV0FQN1ZMZlU0LzMyaTgwWVpBdmI0U3BrZlF2TncyZTdYTDFic3A5?=
 =?utf-8?B?QUhtOHFROUN1UWxMTjNtWFJOSHl0M2t4YloxWUt3WndTU2c3NVZmczhsMGt5?=
 =?utf-8?B?bS84T2hBSEV2YWJxN2hIM2wvWWpjd2lCTi9RZFNzUjhkVlpQNE5DS3pRZXJH?=
 =?utf-8?B?U3JFS3ZGblpCYkdzNUY0QzZuTzlTS0J2VnpJS3lqMkNiU2pyRzRGbCtHbFJo?=
 =?utf-8?B?b1JYQlNmTDBNRkpldUNGQ2t2MURXSTU0LzFxQlB0U2FSNktobUpaZXdCU2NC?=
 =?utf-8?B?ZHI0T3F5cUhEQkM5UU5ER1dCYzVmQ1hjRExnUWg2SDAyNi9QbHZQVksvb2Uz?=
 =?utf-8?B?OUYwZjFuenNHNUFJSXdNMGRnSXBxQnpPWmFJWlBWUk5laWxQUlFYUmJNTSt3?=
 =?utf-8?B?S1BIcStUMmZiY1A1TEV4UmYyS21kOGowSWExalNyelB4TGVyaFNMOVQyRHBO?=
 =?utf-8?B?WkVLRXlxdnozbWpyRXBFVEx6UHUrUUFGbnpjemNlaWNLNlJKUnUvZDMyaEJZ?=
 =?utf-8?B?V3dEUnIwS0NreE8zend4ZjdFRndrZnRIRUdOQmNyR05YRnhUOVRaM1Ftc2Yy?=
 =?utf-8?B?YnVlb2hMTlFkakpZekhhYVRLQnM4VFkxNXVlMnFjOXhmaGNtR1kxZ0RqSDNl?=
 =?utf-8?B?QXFoaEJpWnhQTWFhNTllejRlUko3RXVPRUFaSTJYcFNyb0xFOC9nRVFlUG1m?=
 =?utf-8?B?VXByZTc0NnJyem4wWXB4eTRDbmJXR2lCT0c4YWIrdWlhSmdob3B4RlJpcWNH?=
 =?utf-8?B?NWZmbGsvT3RtWExkVjcwam42WFh5TUdCbGlXcUtubk1EektTNGMvcmwrWjRC?=
 =?utf-8?B?RW5kOURvVkhvU0F0UWdNeldkWGoxM01Zai83aVQ1MEdMYy9ST00xN1lZQnMz?=
 =?utf-8?B?aUMvdTNGZ2xFQXlNV2EzZEZiWHRrV2hURDlpNTdJM296QXlITGxST0lIUzVZ?=
 =?utf-8?B?WFcxd1p1Y2VKMkFuUjZIYTYzZEFpaFNHTGltK1EzMkQ4dTlBNzhBMXpWMklj?=
 =?utf-8?B?b1NzRFh0cFI3dENkOXB5UlBZZjNRNHhBWFdRTG85TEFOS2x1WUdQV2hIS2M2?=
 =?utf-8?B?Zkc5dUVLNUhnR3lxZXBnbHlSUTdjYWFDSEJSYnB5elQveWVhY2hobVlYRGFP?=
 =?utf-8?B?Njk3UlFsQTdacVFjOTA3RHZuL0tYa1JnS0lZOUVBcTFPSkJZemZnRkJ6WElq?=
 =?utf-8?B?SGFYZXo1QVI5L21YaWw3Y2djOGIrRDZVSkdkY1ZpRjBQaGxBUktkYlVtV2tv?=
 =?utf-8?B?c3M1eFVzaU9yZVY5ZU9Ha3UyNlpnSThGb2lHSU9IcG5WR001bldJYmhsMG91?=
 =?utf-8?B?UW9sYVltVEpiaUcxblJDTWxBdTZyYmZWNk0wa3VVelVWcWNSR0hHUDRTcFBt?=
 =?utf-8?B?akV1cmhhTnY2cHVJZmRIbnB1cVFIcnpSUCszQ2c3dGFBcnNpSUxTWFB0Q1hq?=
 =?utf-8?B?VzJVL3lJQ1ZLVDU4ZEZDcGVCYld4UGJvQXl2bHhYQVllVGIvVWpBZ2ozUGFj?=
 =?utf-8?B?V2twTXpmZ01NSVdGT0xwNGU0R1k1Z2NvcDVTakFkTzhEdHlRN0w1ZHp6Q3l1?=
 =?utf-8?B?RmIwcHpOdEhLUnp6dmd4SEdRd1NVNjY5ajl1ZFJsYXlzNEJpUnEwVjNZSml3?=
 =?utf-8?B?QnZvVGZ4RVduVlVFL0JraERUZzhuRjJtZU5QTGx4Vnl4Uk5BQXl4OTFJQUVL?=
 =?utf-8?B?eG1lVWZUTFA2SHJaR2lZbHcxVDN5a2Z2OFgzNnRnRlFFaVBnNzBia3E0NE9N?=
 =?utf-8?B?a1NuVUprM2NaTVAvTjdmVzNreTlEeFZlT3FKZG1SUyt3VTBlR2hjNWhsRnZ3?=
 =?utf-8?B?L2k0TTFGUC9TNkNnSGprMHJtNU9lc1hDWGJHZmtsYVU5Q2ZZcUdmT084bXBp?=
 =?utf-8?B?SmFsa3FXSXNSUVNYMHlYTWRlVitNenlyUWZ2M1JRL2FiTnlpa1NJSFV5ODJO?=
 =?utf-8?B?eGJmK0lEYWtmUEoyNEkwYzM5c2dTSWRVZEdHMnppOXZiSjY1U2lZTTUvNnVm?=
 =?utf-8?Q?Caa9tyKgDlVvkoHQ=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ef7d6c1-1e6c-472d-03c4-08df56d81c53
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:10:29.9124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R59z7YREO78KhwyRB33ksIoIhpdJLUwLM5IpQtnZ7pT8bkvsaxGCqNZEBj5B3u2UaD/iD72+sKWsjYJHcfcxDNJWEFu9rDAq/TxuGg0kBUU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3562
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:10:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25331



On 12/10/26 4:22 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> deploy-cip-core.sh compressed the wic images with xz -9 after the build,
>> and every LAVA test run decompressed the image again, which is slow.
>>
>> In CI builds that deploy a wic image, Isar now also produces a .wic.zst
>> through the new kas/opt/deploy-zstd.yml, and the deploy step uploads it
>> without compressing again. Local builds are unchanged. Decompression is
>> about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
>> zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
>> +0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the LAVA
>> templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
>> compression from the file extension, as it did for xz.
>>
>> The reproducible build check downloads the deployed files, so it has to
>> change in the same commit. It compares the .wic.zst files directly and
>> decompresses them only if they differ. A difference in the compression
>> alone is not reported as not reproducible, but noted in
>> diffoscope_output.txt. A corrupt archive is reported there as well, and
>> the partitions are still compared.
>>
>> The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
>> and *.tar.zst.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   .gitlab-ci.yml                               |  3 ++
>>   .reproducible-check-ci.yml                   | 14 +++---
>>   kas/opt/deploy-zstd.yml                      | 19 ++++++++
> 
> Please no extra option. Just switch to zst and be done. It looks like no
> one needs xz anymore.

The question is then what about local builds should the build wic or 
wic.zstd or both.

Quirin
> 
>>   scripts/deploy-cip-core.sh                   |  9 ++--
>>   scripts/repro-tests.sh                       | 49 ++++++++++++++------
>>   scripts/submit_lava.sh                       |  2 +-
>>   tests/templates/IEC_template.yml             |  4 +-
>>   tests/templates/M-COM-x86.yml                |  2 +-
>>   tests/templates/secureboot_negative_test.yml |  4 +-
>>   tests/templates/secureboot_template.yml      |  4 +-
>>   tests/templates/swupdate_negative_test.yml   |  4 +-
>>   tests/templates/swupdate_template.yml        |  4 +-
>>   12 files changed, 81 insertions(+), 37 deletions(-)
>>   create mode 100644 kas/opt/deploy-zstd.yml
>>
>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>> index bf21e744..bb75e27a 100644
>> --- a/.gitlab-ci.yml
>> +++ b/.gitlab-ci.yml
>> @@ -72,6 +72,9 @@ default:
>>       - if [ "${security_test}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/security_test.yml"; fi
>>       - if [ "${swupdate_version}" = "2022.12" ]; then base_yaml="${base_yaml}:kas/opt/swupdate-2022.12.yaml"; fi
>>       - if [ "${no_kernel}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/no_kernel.yml:kas/opt/targz.yml"; fi
>> +    - case ":${base_yaml}:" in *:kas/opt/deploy-zstd.yml:*) ;; *)
>> +        if [ "${deploy}" = "enable" ] && [ "${no_kernel}" != "enable" ]; then base_yaml="${base_yaml}:kas/opt/deploy-zstd.yml"; fi;;
>> +      esac
>>       - echo "Building ${base_yaml}"
>>       - kas build ${base_yaml}
>>       - if [ "${deploy}" = "enable" ]; then scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} wic; fi
>> diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
>> index f8a79527..29e771ca 100644
>> --- a/.reproducible-check-ci.yml
>> +++ b/.reproducible-check-ci.yml
>> @@ -15,7 +15,7 @@
>>   .repro-build:
>>     variables:
>>       use_rt: disable
>> -    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml"
>> +    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml:kas/opt/deploy-zstd.yml"
>>       release: trixie
>>       # This target include base + swupdate + secureboot + security
>>       extension: security
>> @@ -64,7 +64,7 @@
>>       extension: security
>>       image_base: "cip-core-image-cip-core"
>>     before_script:
>> -    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget
>> +    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget zstd
>>     script:
>>       - if [ "${extension}" = "security" ]; then
>>           image_base="cip-core-image-security-cip-core";
>> @@ -76,12 +76,12 @@
>>           local base_url="${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/${target}/rb/build${build_num}";
>>   
>>           mkdir -p "$dir";
>> -        wget "${base_url}/${image_base}-${release}-${target}.wic.xz";
>> -        xz -d ${image_base}-${release}-${target}.wic.xz && mv ${image_base}-${release}-${target}.wic "$dir";
>> +        wget "${base_url}/${image_base}-${release}-${target}.wic.zst";
>> +        mv ${image_base}-${release}-${target}.wic.zst "$dir";
>>   
>> -        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.xz";
>> -        tar -xJf ${image_base}-${release}-${target}-wic-partitions.tar.xz -C "$dir";
>> -        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.xz;
>> +        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.zst";
>> +        tar -xf ${image_base}-${release}-${target}-wic-partitions.tar.zst -C "$dir";
>> +        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.zst;
>>   
>>           if [ "${extension}" != "none" ]; then
>>             wget "${base_url}/${image_base}-${release}-${target}.swu" && mv ${image_base}-${release}-${target}.swu "$dir";
>> diff --git a/kas/opt/deploy-zstd.yml b/kas/opt/deploy-zstd.yml
>> new file mode 100644
>> index 00000000..c3fe66cc
>> --- /dev/null
>> +++ b/kas/opt/deploy-zstd.yml
>> @@ -0,0 +1,19 @@
>> +#
>> +# CIP Core, zstd compressed wic image for deployment
>> +#
>> +# Copyright (c) Siemens AG, 2026
>> +#
>> +# Authors:
>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# Additionally create a zstd compressed wic image (.wic.zst) for deployment
>> +# by the CI (scripts/deploy-cip-core.sh). Not needed for local builds.
>> +
>> +header:
>> +  version: 23
>> +
>> +local_conf_header:
>> +  deploy-zstd: |
>> +    IMAGE_FSTYPES:append = " wic.zst"
>> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
>> index fe3ffb77..dc3a222b 100755
>> --- a/scripts/deploy-cip-core.sh
>> +++ b/scripts/deploy-cip-core.sh
>> @@ -58,13 +58,12 @@ if [ -f "${BASE_PATH}.wic" ]; then
>>   	elif [ "$DEPLOY" = "wic-partitions" ]; then
>>   		# deploy individual wic partitions, helpful for RB tests
>>   		cd build/tmp/deploy/images/"$TARGET"
>> -		tar --ignore-failed-read -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "${BASE_FILENAME}".wic.p*
>> -		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.xz" "${S3_TARGET}"
>> +		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
>> +		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
>>   		cd -
>>   	else
>> -		echo "Compressing $BASE_FILENAME.wic..."
>> -		xz -9 -k -T0 "${BASE_PATH}.wic"
>> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TARGET}"
>> +		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
>> +		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>>   		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>>   
>>   		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
>> diff --git a/scripts/repro-tests.sh b/scripts/repro-tests.sh
>> index 4f30c414..cde03c35 100755
>> --- a/scripts/repro-tests.sh
>> +++ b/scripts/repro-tests.sh
>> @@ -112,20 +112,43 @@ if [ -f "${artifacts1}/${swu_file}" ] && [ -f "${artifacts2}/${swu_file}" ]; the
>>   fi
>>   
>>   # compare wic files
>> +# The images are deployed zstd compressed. Compare the compressed files
>> +# first and only decompress if they differ, so that a difference in the
>> +# compression alone is not reported as not reproducible.
>>   res_wic=0
>> -image1_sha256sum=$(sha256sum "${artifacts1}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>> -image2_sha256sum=$(sha256sum "${artifacts2}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>> -if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${RED}Not-Reproducible${NC}"
>> +wic_file="${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.zst"
>> +if [ ! -f "${artifacts1}/${wic_file}" ] || [ ! -f "${artifacts2}/${wic_file}" ]; then
>> +	echo "${wic_file}: ${RED}missing${NC}" | tee -a diffoscope_output.txt
>>   	res_wic=1
>> -	echo "Running diffoscope on individual partitions..."
>> -	for part_num in $(seq 0 7); do
>> -		part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
>> -		if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
>> -			run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
>> -		fi
>> -	done
>>   else
>> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
>> +	image1_sha256sum=$(sha256sum "${artifacts1}/${wic_file}" | awk '{ print $1 }')
>> +	image2_sha256sum=$(sha256sum "${artifacts2}/${wic_file}" | awk '{ print $1 }')
>> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> +		# set -e does not cover pipelines, test the archives first
>> +		if ! zstd -tq "${artifacts1}/${wic_file}" "${artifacts2}/${wic_file}"; then
>> +			# compare the partitions below, they are deployed separately
>> +			echo "${wic_file}: ${RED}corrupt archive${NC}" | tee -a diffoscope_output.txt
>> +		else
>> +			image1_sha256sum=$(zstd -dc "${artifacts1}/${wic_file}" | sha256sum | awk '{ print $1 }')
>> +			image2_sha256sum=$(zstd -dc "${artifacts2}/${wic_file}" | sha256sum | awk '{ print $1 }')
>> +			if [ "$image1_sha256sum" = "$image2_sha256sum" ]; then
>> +				echo "${wic_file}: compressed files differ, content is identical" | \
>> +					tee -a diffoscope_output.txt
>> +			fi
>> +		fi
>> +	fi
>> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> +		echo "${wic_file}: ${RED}Not-Reproducible${NC}" | tee -a diffoscope_output.txt
>> +		res_wic=1
>> +		echo "Running diffoscope on individual partitions..."
>> +		for part_num in $(seq 0 7); do
>> +			part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
>> +			if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
>> +				run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
>> +			fi
>> +		done
>> +	else
>> +		echo "${wic_file}: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
>> +	fi
> 
> The changes beyond s/xz/zstd/ are unexpected here and not explained. Can
> you elaborate?
> 
>>   fi
>> -exit $(( res_swu || res_wic ))
>> \ No newline at end of file
>> +exit $(( res_swu || res_wic ))
>> diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
>> index 11f3a5c7..d36aed2e 100755
>> --- a/scripts/submit_lava.sh
>> +++ b/scripts/submit_lava.sh
>> @@ -213,7 +213,7 @@ create_job_mcom () {
>>   	else
>>   		# swupdate -d option does not work on M-COM, so .swu file is deployed to downloads
>>   		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_deploy_download.yml"
>> -		sed -i -e "s@flasher@downloads@g" -e "s@wic.xz@swu@g" "${job_dir}/swupdate_deploy_download.yml"
>> +		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupdate_deploy_download.yml"
>>   		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_dir}/${1}_${2}.yml"
>>   
>>   		# Remove the deploy to download yml file once it is placed in the job definition
>> diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_template.yml
>> index dd02bb75..bf7279e1 100644
>> --- a/tests/templates/IEC_template.yml
>> +++ b/tests/templates/IEC_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
>> index 107243d0..01adee94 100644
>> --- a/tests/templates/M-COM-x86.yml
>> +++ b/tests/templates/M-COM-x86.yml
>> @@ -31,7 +31,7 @@ actions:
>>       to: flasher
>>       images:
>>         image:
>> -        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.xz
>> +        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.zst
>>   
>>   # BOOT BLOCK
>>   - boot:
>> diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates/secureboot_negative_test.yml
>> index a8e42268..0814b868 100644
>> --- a/tests/templates/secureboot_negative_test.yml
>> +++ b/tests/templates/secureboot_negative_test.yml
>> @@ -37,8 +37,8 @@ actions:
>>         minutes: 30
>>       images:
>>         system:
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>       postprocess:
>>         docker:
>>           image: debian:bookworm
>> diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secureboot_template.yml
>> index 723adb34..2a150b8f 100644
>> --- a/tests/templates/secureboot_template.yml
>> +++ b/tests/templates/secureboot_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/swupdate_negative_test.yml
>> index 70d4d770..950368f1 100644
>> --- a/tests/templates/swupdate_negative_test.yml
>> +++ b/tests/templates/swupdate_negative_test.yml
>> @@ -48,8 +48,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupdate_template.yml
>> index 63b3b10c..cd1c98cb 100644
>> --- a/tests/templates/swupdate_template.yml
>> +++ b/tests/templates/swupdate_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
> 
> Jan
> 

