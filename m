Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.61])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6569.1796971438825398437
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 22:43:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=dA/gXqPy;
 spf=pass (domain: siemens.com, ip: 52.101.69.61, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FH2Am5hNoYwmgzE2LbWiB4j3XQivTWbjeJcPN8g3dQj1xbORiJd83YJ5m8io+g7fvwKYZtoLRzQ9JQRsHMBTvNVdwZXV9SkIU8tuwF7UlBs6RqW8LbAzGPD47qU/TOFmYvF5t02jjEOmMuDLp5KHeymBPdLrXmnUnYU6LXjbPPa2wHaV6Y0IGqcHpPVPZAG6+LzNeEKDCftIAtKH0+o3kMMcspf6RJps8rxuAX4Tz+obn/b5HK/G9QnvaLMiHht6uXPeLHwT03BPGLCQqq0yfuHqesPSqR/Zipn3hKwjewnI5cAgPPC2t1cNgzbCSVkfHjexXILq9XuXCWexx716jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=glUl0+SJVvoNQhqv0zM/8EDBXFqxvbEvj98StTXIU74=;
 b=rBJZs9vlas/gUu2qHVi0vgPELiBtrPvtPRQjo0TdJqllDtN5xSZUWxZC6gQRJNHq94UXwxyZUNesqDJDykxGyFmxYEuOJtCtFTBLiBf/lvlQwZBUTicUF+tU0vHxf81UvmlhOX8uFNaRLpgi7iOJ+CyPjXQfFCCxh3RtHR3ubotXvZ+9AdbyBEIgsAD//KFK1EZfUwN4ln/SGr+0DY/urUEiFH6UESMkjbu7no4GcGd4P4Tkpknx5NN9OW6Tt8mDlkqU50Zaa30P7+o3puI86E9slp4kbnoJXl7Rg25JhGBV3ZvdBedfDpzafo4hnNYXal4oByqllFMvb1HDPr/kOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=glUl0+SJVvoNQhqv0zM/8EDBXFqxvbEvj98StTXIU74=;
 b=dA/gXqPyWirNT3kz+DsvqUK16POrjKSePmXIs1S9/MhQ5ah0qlXq1wZoSXRAOgt5W8s5BJ7Oj0/zL0K01kvSnZBHdh28eJBmr2drpS14waDNks9UI1w9T4Lzxl+0eBcA91n+w3gRfkfuwGH847Bi0ChsN1Ezdzp7ww3pWJ39kg9oFVnG43YOFWLV6gX/a9J7gIW3EjLsTgPfrbsulK8QUXI25Xz1H6WUr6HNwVp0/+0IZ45YWK7w5fd9A6fcxZK2Q0ytsXFcL31vOmBNc+r8OlOtluHT+5Tk0DJdkkSDJaQoSRJukWnyxeJBso9Lgq9B7fQYK6BHgAwntDGkxcQ2nQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB4PR10MB6045.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 06:43:54 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:43:54 +0000
Message-ID: <99bf3fc4-384e-45ee-8de8-10a06eb5f71d@siemens.com>
Date: Fri, 11 Dec 2026 07:43:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6
 remote session idle termination
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Gourav Singh <gouravsingh@siemens.com>, cip-dev@lists.cip-project.org,
 Adithya Balakumar <adithya.balakumar.f33@mail.toshiba>
References: <20261210125807.350053-1-gouravsingh@siemens.com>
 <4b955d74-fb00-4715-87b8-30ceb801c2b0@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <4b955d74-fb00-4715-87b8-30ceb801c2b0@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0022.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::8) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB4PR10MB6045:EE_
X-MS-PublicTrafficType: Email
client-request-id: c2ac5036-e774-445f-85ca-e684ef3a68c9
request-id: 948de047-fcd8-423f-b8a4-08df5752200d
X-MS-Office365-Filtering-Correlation-Id: 948de047-fcd8-423f-b8a4-08df5752200d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|56012099006|4143699003|11063799006|261009223027099003|6133799003|55112099003|22082099003|18002099003|261022075727099003|10067099003|261102130727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: I3uaR9sDXdOVO6MbKXUeveVdKCpinJsOpu8LFiBJXnMaraEWr4K8MiVHtvXeoqtGA/4eXMqsG9koOrX43rDtrEHtqkwg01t+ivQ3FJYmHO0BN7YBvE7w58TqAyuHBewJ5H42brqhrbUq1+RUiuqfWO7PKEM90eQHzY1SELSKIzrQeB6IpZo5z/Sub1ULxkAc9Pksyzq6HoQ5ww6Q1PQ8VjF6SAH9ByCrk0Oqz+zRl1uerK+k/mwBmejWmR4CCMZSq7DxS4HgU9miArUyHt3iTo5nj5fj2QKxTKOEJ9g4mxCA7EBJ+gKW3opesThD1gdBZfkUhs2tmvBQ9Ty3H0T2OF6BeoYcsMlBAuQscR6S2AskzFRBXyW2/2ZZSING2gJd1Le8eTQ80T9r+EekVXy7LezZYwiUOqh5+AR/XNskc25jbji1PReHFK6mJv4I5Lz96xo81zJ4j18BDZnnA11UrMvDPhc1VcMnhp0SmPKyhRRCAgOh/jQOizhZR1kUUYJKFwmaZcQUIm2bNvFzx7umevYdhPW7cXYZXG7YD3/G707lmcyL4B+7GCGfUIZ9DijkBHkRiHUF9V1PC8bfl70cQQ9JX6ls3gsU4HeGhJLW5rjip7vPjIVrMTlZioHOVYuR
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(55112099003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261102130727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVBvdSt0TzRLSFRxVERhZlZVZE5YYnFndXFFeDJkaFZBcTc5TVdSUFFmL3ps?=
 =?utf-8?B?UDJTeVBXYm91VDNsVjFvM29OcmFUVGk0Z2Q4Q0RIbGNsS1NteFdhZGY5Q0hE?=
 =?utf-8?B?enJGcS9Va3hxRDlTWTNXb2IrbHREbmZTUzN0RWlJZ1hrbzlaRHRheHF6QWtL?=
 =?utf-8?B?RForVFdKby85cDh3R2hITmFmQWMxeEY2YTVGZ09Ob3dnYUJwMWh6L2hhRWZt?=
 =?utf-8?B?cVltb0k3RTkvUHZkNm51aXZxdlUxT2lIbWliUVh4YVZqYzBLN2xIUGpZbkZy?=
 =?utf-8?B?VTR2b1pJYnk3TytaRWZaR2FzMTRGaXJ4VFlycTAvVGFKVDJoZm4xZVF3azRK?=
 =?utf-8?B?aStGVzRaS0VhOWI2Z2JtT1pXc2R3KzcxUjBIQkpNaUpDZ0FPMzV3Q09CbGQx?=
 =?utf-8?B?MWxXSlM4aUFPTE5tSmdySjZFekRtS2JqSEJJVDdIc1RpWHlFaXdHSHlxOHlM?=
 =?utf-8?B?TTh0YWJpaXVudElSWW9oY2EyMjNuMzdSTHZ5aXRIMW1rUjUrZmswQzNKU0Jn?=
 =?utf-8?B?MkowUHhlZW1xM3VYWmQ5UUJrWDNlZ28zdDd2ZVkxYlZ0NCtlbHRzZE1HTS9j?=
 =?utf-8?B?M2FycjhmMC8ybWhqQ29zclN0VWF2QkhBd25hM2pMUm5uSUVsNG5BZWM4NWsv?=
 =?utf-8?B?MFZUZDJNTXV6Q21FcUxQQ3ZjVXE1UDhXNUkrT1pIMEcvdjB6Q1JyQk9jSU55?=
 =?utf-8?B?VVJ5TmRIV3M1eW9DYWprT2JsOHZLZU5lamEzMlczRGlML0d2QTJ5bEF4WXk3?=
 =?utf-8?B?ZFN6TkYxSnRLZk1XNzVPT0IvbEMzOGhiZkJaNVZhVjNpQ09EWFFyZksyeHQ4?=
 =?utf-8?B?aXFMb0xEZUl6TG44cHI2VmUzNHBkaUJzZXlZV3J1VmhMd1c4anMzbTR3T05v?=
 =?utf-8?B?VU9vRys1VmVGeEVVMGk4UTUwb3oyVENwVG45c0JzaFYzWWlLUkJLUVgzL0Y5?=
 =?utf-8?B?eW5nQVdRd3EvWTk2SDJRblNUMTdFSm9SWWhLSkV4dDRYSnoxSDM3NU5qYkVT?=
 =?utf-8?B?enFPMFpoK1Z4d096VkpOZ1hMN2tiQnNrNDBnVmhnTXZRVUxJQktva3ByVkx1?=
 =?utf-8?B?YWQ3eXJOZzk4QWZTeUFwSEl6V0NZb2J0OS90Y1cxK2pVTWxTQTUyemMvWnMz?=
 =?utf-8?B?QkphUjVFRkhoZmNXRGVDMWtIWnhON0VyVzBHcHNUZWU2Q3FjYlVyalprZkVJ?=
 =?utf-8?B?WVc0Rzl6empjdEZqWW4ycGpTZUkvaGZSalRyUWZBc3g3VktVYUh0aTFRM0Vw?=
 =?utf-8?B?YVNjbHp0MFNacURPbUFnTU5aVS80NHJnRUVkR2U0RTN4TWJVb2dDWStteTg1?=
 =?utf-8?B?bGZwdHZZYkljMFBFNGZFNWxORjA4K3p0d1VJR0dvbHVTRjIvUzAycElnZjFD?=
 =?utf-8?B?dmJhNHdXTERuMXo2RitYcWtNMysxWXg1ZGRMYkJFbXVkZlVTVnhLUGQvbkx1?=
 =?utf-8?B?UDY2aDZ1eTVnOFZ2cXQ0c0xVK3B0b0l5cVZFK2pFWCtjRUFJNU1vRFJWUE1R?=
 =?utf-8?B?c3N3c0p4RXh0SXcxRGpjaHdJazFHaldXelNNRnMzQUJkSHplTWF2Zm02Skcv?=
 =?utf-8?B?NVAyUUNTZWJHODIwWVlFZG5PMkE0dHdhV21DaW5mUlgvWEVjZUJGK002cE9p?=
 =?utf-8?B?cVVpMjN0RUNWRjU3c21aU1ZTc1dHZi9uUjY2N2FITVU2QnNFZmp0SUF3VjM4?=
 =?utf-8?B?ZnM3aGRablJIenFaNTNhZ3ZqTjcwd2ZKcitaejJYZjVpb204Z0xzZ1VVbGxK?=
 =?utf-8?B?UGlnUmk5ZUJrT0NoeGJWK1FPTldrS2tkOTZTWjNrdDg3cVAwbWVLOE8rczZo?=
 =?utf-8?B?RWc3dGVFZmtaQWFsQnpxMUZNUkYrWk9qbjRsRzBwdFl4OXRjaGR5MDNXUm1t?=
 =?utf-8?B?bkRPakowWCtjY1plRHFHbHpPdkJTSFZLQU9QY0hlR3BYdEt6eSthYUJVN2dB?=
 =?utf-8?B?eTVaU2N4Q1RNZkx4Z3pUOE9zRXFESGRxRituYlpoZ1F1ZGcvQWFqdGcrV0Fn?=
 =?utf-8?B?VWh6TTNRSzJvMjh0THV0MDRhYkJUTmtzeENaZFZzcEZOcjI2bUh0bUNvQWNC?=
 =?utf-8?B?M21aQlVJRzFPZ1pyNEYzSDMycFFMTTlqaGxNSStScXR4emUwZDJlcGNkSmlX?=
 =?utf-8?B?cUhOc0dxbEdjMlIvT3M0K3I0M29RcTJwREhVYWRKQnZhS2wvMk43OE50Y0VP?=
 =?utf-8?B?WGFZbnlBWDMxejlPelBsWGgrdFJieGRtT2I4OUZ4ODVCamZZVXlQblNrcmdL?=
 =?utf-8?B?VDRqUFlyNExaQTZ5cjNDNk1DTjFLYVZxUXdzeWFCelVSUTVFdEVhck1QbGN5?=
 =?utf-8?B?ZmM1SU9pWlR1ckdRUE5rWDNwMzBQRDhuTlE2QjdzU0IyMnBBejcxQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 948de047-fcd8-423f-b8a4-08df5752200d
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:43:54.7581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K3stE+r2I9el8mBWTeBhh/Bw+h2NsR7509SZQ53crOVArrcUveWlFSfnUu42RP6LGRkJIDBn4CRagTatd+Dhqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6045
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 06:44:13 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25348

[repost, correcting Adithya's email]

On 10.12.26 14:09, Jan Kiszka wrote:
> On 10.12.26 13:58, Gourav Singh wrote:
>> OpenSSH ClientAlive probes detect unresponsive network peers rather than
>> idle users at the terminal prompt [1]. Consequently, the existing
>> ClientAlive configuration fails to terminate idle SSH sessions when the
>> client host remains connected, leaving IEC 62443-4-2 CR 2.6 unsatisfied.
>>
>> Fix this by replacing the sshd ClientAlive configuration with an
>> /etc/profile.d/ script that sets and exports a readonly TMOUT for
>> interactive SSH sessions. This aligns with the CIP security test
>> suite expectations [2].
>>
>> [1] https://bugzilla.mindrot.org/show_bug.cgi?id=2627#c4
>> [2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/commit/13a574222450323951c4ead8b02bc8f3d4b231f4
>>
>> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
>> ---
>>  .../files/ssh-remote-session-term.conf                |  8 --------
>>  .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
>>  .../security-customizations.bb                        |  6 +++---
>>  3 files changed, 14 insertions(+), 11 deletions(-)
>>  delete mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.conf
>>  create mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.sh
>>
>> diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.conf b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
>> deleted file mode 100644
>> index 171ea9b..0000000
>> --- a/recipes-core/security-customizations/files/ssh-remote-session-term.conf
>> +++ /dev/null
>> @@ -1,8 +0,0 @@
>> -#
>> -# SPDX-License-Identifier: MIT
>> -#
>> -# CR2.6: Remote session termination
>> -# Terminate remote session after inactive time period
>> -
>> -ClientAliveInterval 120
>> -ClientAliveCountMax 0
>> diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.sh b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
>> new file mode 100644
>> index 0000000..566f237
>> --- /dev/null
>> +++ b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
>> @@ -0,0 +1,11 @@
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# CR2.6: Remote session termination
>> +# Terminate idle interactive SSH sessions after inactive period.
>> +
>> +if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then
> 
> This is limiting to bash sessions, right? TMOUT is bash-only? Then what
> do we do for dash shells?
> 
>> +    TMOUT="${TMOUT:-300}"
>> +    readonly TMOUT
>> +    export TMOUT
>> +fi
>> diff --git a/recipes-core/security-customizations/security-customizations.bb b/recipes-core/security-customizations/security-customizations.bb
>> index e5855a4..68c06a4 100644
>> --- a/recipes-core/security-customizations/security-customizations.bb
>> +++ b/recipes-core/security-customizations/security-customizations.bb
>> @@ -16,7 +16,7 @@ MAINTAINER = "cip-dev <cip-dev@lists.cip-project.org>"
>>  DESCRIPTION = "CIP Security configuration for IEC62443-4-2 evaluation"
>>
>>  SRC_URI = "file://postinst \
>> -           file://ssh-remote-session-term.conf \
>> +           file://ssh-remote-session-term.sh \
>>             file://ssh-pam-remote.conf \
>>             file://ssh-hardening.conf"
>>
>> @@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append = ", libpam-passwdqc | libpam-cracklib"
>>  # Append systemd PAM package to limit concurrent sessions in Debian trixie
>>  DEBIAN_DEPENDS:append:trixie = ", libpam-systemd"
>>
>> -do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/"
>> +do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profile.d/"
>>  do_install () {
>> -    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ssh/sshd_config.d/
>> +    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh ${D}/etc/profile.d/
>>      install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_config.d/
>>      install -m 600 ${WORKDIR}/ssh-hardening.conf ${D}/etc/ssh/sshd_config.d/
>>  }
>> --
>> 2.39.5
>>
> 
> Jan
> 

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
