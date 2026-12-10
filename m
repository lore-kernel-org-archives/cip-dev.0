Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24371.1796919355722821490
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:15:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=zyrE2hIw;
 spf=pass (domain: siemens.com, ip: 52.101.83.6, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=id1BAjn56/dWO5vstyRJmlDthMapK2sPdH262lm74c11DR7rDaqTxRH8b5XRwTfXEH1K+KuwW3c+j4IYhXVk+euMFraEoZPbCTHa+/Xiozz3c6GbO+fJh2C1lUm9MB/qP/pzLsOrvoSQKX7KLJrNW51LCXr0CvA6bbK0NHpkLSsi3+l1ZjpJj1p0a8NseRxokJrq4QJlY/1ufU3rfqI72YNGeFi/rOhVqY0DcOiX6/2lb0/t8r4giSpZaRug2rbrxqMzwL3N3zTBdfuw/5faEzE9NEKpmwOsUVSv0zvBVJ06cDAVxXKhwZhc7NXdMvi47138tA1pp3X7YvcIwRVetw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S32/aaEVnCjg3UNDNYn5QFbnf5ZPCWTOlMpgElk6grQ=;
 b=JVq2Cya9BNSlYlUgHN/Lwev/Xl0mPe3xZ1+PdKbI38HyWSZNjgF2MpvheyFxk/FLp3++yaWvTjyQ0v1SgUzi/XeXS0MqmmHMI4lLxHg0zlZ1EgLc5RsWmuF739zkAMQnYMmRvZ8KF9nVcbdH7fRtTE1nESp4gkgvd7TLWQ8Pis0zDGZyBT5OQWJyVgvbqstmBvyX15LMjXRlwd2P2YGnM8k/wLKcRoexyF0aKFVzuFK/fbykXbIZO7wBxabRnGzDWHMkopgssiF5i7+XL3PrO2onod4U6lbdOytBRHCkJXg8pH/lZ6BYKcAf2TjOcLQHv7U6Co4LWuxyKiJ8mCJR2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S32/aaEVnCjg3UNDNYn5QFbnf5ZPCWTOlMpgElk6grQ=;
 b=zyrE2hIw1fugQQHZBh0xPsTXJYkHC0eXpHuPIerkK08HeVAHJoNoIT3FRF1bXHGilhsjSjCkn1/afL8CHJOM++TbD158UZJDnmuPVCgV0udVf01YE+iIoUxh/kSg934Z1ARoHbCmXMypxqeT5ug4QkWJsSPHDbqPcXaZmhh5T5lSD2dVtyfX9ca1naHhpIrVrM6o48NTpfw5kKH65zb8ZgPSs2DRtmgLBQ6coUCsyfTDtpa+HMYw0D0uVYoEp6MBUkAgjHy9OyM8nYdwXHoGVEX56yT/RGkc7bIJFiI5IBuNA6o5fb/SBnCIKaRR7vXdUjkQ47hxzK8saytLZfAj9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS4PR10MB5943.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:15:51 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:15:51 +0000
Message-ID: <78699ca9-9769-4db3-9b45-0c82b753e3e5@siemens.com>
Date: Thu, 10 Dec 2026 17:15:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 10/10] tests/templates: do not
 fail the test for an expected swupdate failure
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-11-quirin.gylstorff@siemens.com>
 <11d8c363-786b-49cb-964b-055f2753d5e9@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <11d8c363-786b-49cb-964b-055f2753d5e9@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0196.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS4PR10MB5943:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9f2fc64c-dd79-40a8-9412-1a8d8dfa2136
request-id: 58a752bc-8795-4905-840b-08df56d8dbaf
X-MS-Office365-Filtering-Correlation-Id: 58a752bc-8795-4905-840b-08df56d8dbaf
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|4143699003|5023799004|11063799006|56012099006|18002099003|12006099003|3023799007|55112099003|22082099003|261022113327099003|261026121527099003|261028144727099003|261022105027099003|10067099003|261022115727099003|261026135527099003|261026130827099003|261021121427099003|261021135927099003|261021123027099003|261021130227099003|261102123227099003|261009223027099003|261021133027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: NfY6VQ2GfKvTibB4Xwn6uKdfnEKk3oRCfO8JgesM6rvLz5qivGao0J1tOiIJ1T7mk2xVm2sb4ShXe8OO1kk8KHrZvdts80qkKbI6AgNqYD6hOj/yLk5mK1ZUiZ0HmhU5rBYjWzI2xKDkjKCq0TOuuz0WNcRyHHb1MkFR2RfO8U+yhhQSh+D9WVgr9alqlvxsVFMsep/x0o1A1DAFDrIix8K0hggzTV5PloxUFsw5ST9GrI2te0VKkHYywiR1LwhWv590C2rbvzALUUQe0oFIsV23eWfXT/7pYgRpRXNOmhbRJoq0iOgMhsYYCj9zbAUfzB5jGYd41itBU43jFQCIk9Tu9BHM/u51+DU4SLn8CsHoHy6qgxPd1VLB/4CzTjqlTFgamD/9O4QUfQ+LTfxhH575VR1q46pmocIvW53JIxMK8x1KyxhCQxyjl/z1E0LqR82/MQ8cBPr2AjGuSgPI1JHPZupUnTBqY0fLwMkb6ic9rGPgfyJR31rDqInsm+QIpm5xGgsvNRdvlsZ22s79BsmLJb76b/jNSxNvuhUJuCSSD9NEi70GekMB5zVRCwG7pzMWjCg/O3NuwKs9dI6/aNENcwnKKh7iVicU8L/yQ1SZUJd6BKQ6UuaPx2AZQtfug5VTbSHoYdYvCtrXtHlEv3+DvVcv6ho3mx7Ez4SxCwk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(5023799004)(11063799006)(56012099006)(18002099003)(12006099003)(3023799007)(55112099003)(22082099003)(261022113327099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003)(261022115727099003)(261026135527099003)(261026130827099003)(261021121427099003)(261021135927099003)(261021123027099003)(261021130227099003)(261102123227099003)(261009223027099003)(261021133027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjUyd0w5azFrRG5xRUxScko4NHNvakl6dUxwMk9mM1o1LzNYWnQyVms5M25F?=
 =?utf-8?B?cmlVME1DQnMwOXdHNkFxR3pXcEN3MzJCV0dwQ1R3aWwyeGJRMWdKekp6cTJ2?=
 =?utf-8?B?QS9CM0lwQXFRUWU4OVRsWER1eFBwb29oTGtFTWFUYldMNkkrUkU5S0xjRmV4?=
 =?utf-8?B?SGF0K0N6eVpPYXNxTHM1QUdwWlg1RU96R0dsQVhHTWN1MkNUems5aGNaVzRK?=
 =?utf-8?B?Wk1vcmpIN29OaWNxWHNEWXJuOTZGaGxzejV6a2ZGNkw4YU1sWnI2VTdlYTE1?=
 =?utf-8?B?WklJVkVTYnloazhsTE9ZREhsN0hwZXkrRi9JelZVRmNWNVZSRjBSSTh5N2xt?=
 =?utf-8?B?MC9OR05YcVgwNkRlYm8ybkdydTFiOUQyaXN1eGRTSWNXOStFZk9IMnh2eFFT?=
 =?utf-8?B?NGcvSzJHRlNHZkZ4elE1ZUJNa21xK01NQVRDMjZORS92T0tyMmZCZll4L0kv?=
 =?utf-8?B?SGxRQVR0RGoyNlAyeUlObTYxV1NZR0JDNlRrUFFwbC9qbjh2VGNuazFxaUtG?=
 =?utf-8?B?dEQ3a3duVUJMaHI4MEtncnZ3bnRhK0NzejYrQmF1V2txdHlPeUhCaXVFdzkw?=
 =?utf-8?B?NnVKZGl3Qk54T25lUjArY0VjSjBSZUFpM24vQ2F6WjJNcEhiSUtzdkhKY2sz?=
 =?utf-8?B?SHBJZzdyNnJPY25ZTnBOUHZxWGhVcmVwOXlXbnVUWlpUZVAxTGtKUHZYT1k1?=
 =?utf-8?B?RjNZVFppZWZ4ODVlazllQ1Y5R2kxYitLdG1ZbFR3eW5uOFl1QWFBTzVjbnVH?=
 =?utf-8?B?YnEvUUl1UHpxZytzQlEyaVhMajErdlpZM0tvdnplNitpTnRGazNuQmlXdnlh?=
 =?utf-8?B?ZXJXdVNsSXZhZmQ0UTB0K2xnSUc4S3RZNE1kUEo1eVJEWHFaN0hleis3anha?=
 =?utf-8?B?bm15dlVuSFBNT0JVdEZmaXRYMXAwMXNTbUZFQlJaR0lzeFlPYlNobWY4eEFr?=
 =?utf-8?B?VmduZkUzOXljKzU3WGZ3aG1pejN0Y0tmc0llRDVZMnlKdk9nUlRvbTVLQWpi?=
 =?utf-8?B?ZlVNNE5uVUlVdmhBZ1A4cEs2NEJCc1pFVnNLcmNaWjdqYStyL3l1Ujlyeklx?=
 =?utf-8?B?NU1Va1ZuL0hsSGRVU0xPVW5TNHUwZkdyNnFHb0hMc3NqbnpDUm84bC9aWUk3?=
 =?utf-8?B?ZUdibGhkQWRHUHRkWGsrbWM2ZjZ4blAvRUJHL3Q2RXR4RFlSeTBMRkdnMlha?=
 =?utf-8?B?NDQ1MU83c0FiTzVGeXN1S1EvSkk5L0RhZ3B5dytobnRONk9IRnBxNXFnS05Q?=
 =?utf-8?B?c0xVZkZpOXRIeEwxTm94bkc2MDFEMjNGYU53ZGJ0V1NDQkk5VlRXbVJMYlN4?=
 =?utf-8?B?dC9Ec0N0NGIvd0d4eGVKSXFWZU9EQlFmaXh3ZDJNanZaVjJRS0cvUVUrSmYy?=
 =?utf-8?B?NUlxY3phUXhNWjIvOFAzUG9WRUVaMTRXS3FPZ1ZQRUFuSWpKd0VNNGVNWkdC?=
 =?utf-8?B?clgrTUY3dG8vYm92c2hpV2NTUkNtelRHY1VFTnhDN3U5Q1JobmVFSjZhYkMw?=
 =?utf-8?B?R2g0VUhQallleTZ4TS9DY09EK1ZxdkExN1F6cmJjdXluN2dWa05nYlJ6YWV3?=
 =?utf-8?B?cXBra3lZRStLSkc2UUR0MGtyeExPVzVMNnpLMTA4bTZUK1F3K1VHRG1uZkgy?=
 =?utf-8?B?OCtTV1dSZ3JHRlRxS1FsSVYzY1JPbXkzNy9VcEl2ZXY2L2wzamE0c3VUUndk?=
 =?utf-8?B?d2VqWGJFUmRhMVorU081aktWa1JIaFZFQ05wYlVJUkUzRFZ4NjdkZ0c4VGhq?=
 =?utf-8?B?NFAwVUVQUEtUVjB3S3QzSFd0eEpGUjAxSlFzRlplcVdWNGFNNE1Ya2JwdVFq?=
 =?utf-8?B?ZGY4eUZLMlAwKzdEUkM5d3JRK0JYditsT2VWSDEvY1p3am40b3NkbHdxUTBS?=
 =?utf-8?B?a2lFU29WejlKVlB5ZEtwc3pjK2ltRmllTDdiQlgrTkNFVWxvNkE5NGs0MmE2?=
 =?utf-8?B?TDA1ck5RbnB3N3l2QVlZYmVhaEVZU09XOTlHdVdVeS9Zd3YrRVptK3k0VTlW?=
 =?utf-8?B?cFB5N0lja1l0VlFKclk3ZXJqUXNBYWU3TEdFck83NzU3QUtLNk90SnhTd211?=
 =?utf-8?B?TmRmRlp5a2pobG91NWNpdnFYVVYwbk5KWWl1bkpVMFg5MVZmcUp2NzdKT3Vy?=
 =?utf-8?B?Ym1MYjI1c3dERU5KWEZhMGxHNGQzc0hIZ01KUkNzWWJyemRVbkhUWjJBTFBP?=
 =?utf-8?B?Tzc4OTU0K29zNFFEaUZpbk1GSk9HZGEvUzNweVU5cjlXOEFwajFnaGlQdi8x?=
 =?utf-8?B?d2dma0ZFc2FVSWkySUswV1ZtVTNUSnY1T0NMMUpqMjNDNVdhTzQwYlovUkZu?=
 =?utf-8?B?QlJaM3hhYmNOKzlmcUVTa084d2VaTG5aNmV1eXVwNWVsdE9lTjlCeDdld3dv?=
 =?utf-8?Q?yxFHxuYZBhtmQ25E=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58a752bc-8795-4905-840b-08df56d8dbaf
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:15:50.9583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s5T7ixoGwcNibdLRnhCpGdD2KSmAqgXAIKAU8QwS30SRflQxk6Huh8LnIKb7uo1WJ51B6CsDKZWafgEAheJuXr3TanosqoQx+3O0C66Kk7M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5943
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:16:02 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25334



On 12/10/26 5:06 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> The negative software update tests expect swupdate to fail. The LAVA
>> test shell runs the steps with 'set -e', so the non-zero exit of
>> swupdate aborted the script before the result was checked. LAVA then
>> marked the unfinished test run as failed although the job did what was
>> expected.
>>
>> Ignore the exit code of swupdate and report the verification as a
>> lava-test-case with a pass or fail result.
>>
>> Also in the corrupt swu case linux.efi does not exist as delta updates
>> are used.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   tests/templates/steps/corrupt_swu.yml.j2          | 4 ++--
>>   tests/templates/steps/corrupt_swu_artifact.yml.j2 | 6 +++---
>>   tests/templates/steps/same_uuid.yml.j2            | 4 ++--
>>   3 files changed, 7 insertions(+), 7 deletions(-)
>>
>> diff --git a/tests/templates/steps/corrupt_swu.yml.j2 b/tests/templates/steps/corrupt_swu.yml.j2
>> index c610048a..64b4ebf6 100644
>> --- a/tests/templates/steps/corrupt_swu.yml.j2
>> +++ b/tests/templates/steps/corrupt_swu.yml.j2
>> @@ -10,6 +10,6 @@
>>   - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloads/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>>   - mkdir -p swu
>>   - dd if=/dev/zero of=/root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu bs=1M count=5
>> -- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
>> +- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>>   - cat /root/swupdate.txt
>> -- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then echo ".swu file corrupt test verification successful!!!"; else lava-test-raise "Fail job"; fi
>> +- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else lava-test-case corrupt-swu-rejected --result fail; fi
>> diff --git a/tests/templates/steps/corrupt_swu_artifact.yml.j2 b/tests/templates/steps/corrupt_swu_artifact.yml.j2
>> index 9a497834..62dfc271 100644
>> --- a/tests/templates/steps/corrupt_swu_artifact.yml.j2
>> +++ b/tests/templates/steps/corrupt_swu_artifact.yml.j2
>> @@ -12,7 +12,7 @@
>>   - cpio -ivd --directory=/root/swu < /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>>   - dd if=/dev/zero of=/root/swu/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update bs=1 count=256
>>   - cd /root/swu
>> -- for file in sw-description sw-description.sig cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update linux.efi; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>> -- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
>> +- for file in sw-description sw-description.sig cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>> +- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>>   - cat /root/swupdate.txt
>> -- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then echo "kernel file corrupt test verification successful!!"; else lava-test-raise "Fail job"; fi
>> +- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-test-case corrupt-swu-artifact-rejected --result fail; fi
>> diff --git a/tests/templates/steps/same_uuid.yml.j2 b/tests/templates/steps/same_uuid.yml.j2
>> index 404726dd..aef64ca2 100644
>> --- a/tests/templates/steps/same_uuid.yml.j2
>> +++ b/tests/templates/steps/same_uuid.yml.j2
>> @@ -13,6 +13,6 @@
>>   - current_uuid=$( cat /etc/os-release | grep IMAGE_UUID= | cut -d'"' -f 2)
>>   - swu_uuid=$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=' -f3 | cut -c 1-36)
>>   - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
>> -- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
>> +- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>>   - cat /root/swupdate.txt
>> -- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then echo "test verification successful!!!"; else lava-test-raise "Fail job"; fi
>> +- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-test-case same-uuid-update-rejected --result pass; else lava-test-case same-uuid-update-rejected --result fail; fi
> 
> Does this depend on anything in patch 1..9, logically? If not, please
> move to the front. Technically, I can't apply this first because of
> previous refactorings.

logically it does not depend on anything. I only found it late during 
testing and added it on top without any thought.

Quirin
> 
> Jan
> 

