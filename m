Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11166.1797430364820859148
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 06:12:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Pg9jfppL;
 spf=pass (domain: siemens.com, ip: 40.107.130.64, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCwlNVpHSRtikA/eUGQqIYQ+NNm/59sgqpeX7CdgjCko3GTkySNnPdgmkjSEk0o7+XKjOdnikB6NMbNZpwwvWcN37RwqR+OqZnpYSzChyoPSHRmsiQ621/5SQjvKSlchWdV+oH7vyFwvpkjWRURD00/MncIsAUucduYQQFbCLhztvF7Kq/aDRqhx8uSYiFHh5YJqawu1BAVs7MxJB5TYn73hb19mU9KWZVmr9yczgZJDdH+9dLbcEotzQLfCJtMkEZfm38/Whgbya85l8ritYYfNN3jNkZVGzn1rJeM4l7fYstz7twH4ohInUNSIDtO+qMxgnmB5iTwY4p3L0xVsLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ewm8MVCfoT60D48ZajegU1Ns9+F2GEUoOEWXPtn5uqE=;
 b=PYJh7imgRxXHbXMj+KK5e6C3gDnzSMwk/cLkKJMpLAR2RpQPhCmVzcWNnzRKejFwkBtKKy3b6kINyohgtWk2ytPOutFj5xSRsDX862uR9oXoWt0EdWztFwsnR7Ef9gNVthBiNX7fwQxKuRL3ZrVvwjdyWtkZbpN+EmJoKVoMslDFJv8D06IYZGcAoLyDm6K+VcgQRL4qSW6qF3AHBB4CWWiPTWoAuJFHnLUeWvRyet73qm69E3VHQ9bgpJKykii+rgOpvybLn91xj8YH+Sc/DYAAkOX8cYDwTsysgUrhfqWH0FwNdkALPpHrZxdmrPqJ32MWhuYnoNGaLPwkzO5mjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ewm8MVCfoT60D48ZajegU1Ns9+F2GEUoOEWXPtn5uqE=;
 b=Pg9jfppL9W+WbX8axYpUy9k4nZPPjH4n7MvA2HMds0aLOdltsdz8YC0GU0zfr4Z4Bx7ntAhLc3GxlQmbmZg8sDZXfEr1ehXxlEz0Q2cfebEKLbQYboisKJcrgGPrt339gA12Vg3+0+SyEMQ+ro8sPkLY8/UPQZysnrtRuiUlGV2KbbRMZORyRsTaeJDBkvHO9fKL8MNiBWzUvM7nZ4voN2GP+Ct2PPkGK8ryH4z5SiuguiW4R1DIifZc9UzGmst+8XByhb94Ue9cNgneo83eMCxPE6PQH+VjIWPtgrsm8Q9ar07gZULFaOTIwnQlYHqoIvSoeBbAncHzUk5NB1/ocg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8728.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 14:12:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:12:39 +0000
Message-ID: <8a23257a-4d8b-4fa6-85c9-94c973a8b176@siemens.com>
Date: Wed, 16 Dec 2026 15:12:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH] ssh-pam-remote.conf: Remove deprecated
 ChallengeResponseAuthentication option
To: shivanand.kunijadar.v45@mail.toshiba, cip-dev@lists.cip-project.org
Cc: kumar.dinesh.h95@mail.toshiba, kazuhiro.hayashi.f74@mail.toshiba
References: <20261214085123.3225184-1-shivanand.kunijadar.v45@mail.toshiba>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214085123.3225184-1-shivanand.kunijadar.v45@mail.toshiba>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN0P222CA0008.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::12) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8728:EE_
X-MS-PublicTrafficType: Email
client-request-id: 565d1380-b9ba-435b-aa97-7f5cdf7d9961
request-id: e463b77c-82a3-45d1-8834-08df5b7ea482
X-MS-Office365-Filtering-Correlation-Id: e463b77c-82a3-45d1-8834-08df5b7ea482
X-LD-Processed: 38ae3bcd-9579-4fd4-adda-b42e1495d55a,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|55112099003|22082099003|18002099003|56012099006|261022115727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: rlwncWuoXVh8dFNzvTiQRfg4+5KS42MInJGKr1anrS7LRZygCrhPiTIT7cEWrPGGPvO478fykng+o2tx+c3WxsGvApdWLjrfslzdzsVxKojcmFF+ta+b2KV8WiOBcsJVIzbzLQUX+E4IyrhAkkiCun2iy7D4LR66QC7DCq+949KX2tyvyy3u8Xl1sX7MSTmfaie2Gi1DSt87h/xWMS4ftYcar/JjD/DiPylOHmljs7GG0ZT7lbCvUwsT6ZEmynKuylbx25c2cmOScNo5mTev2dvi2zBEJynh/zvgFM6gWAtwbqlhNi2XotO80P54y4S3dnVoU+Ztdi5v2eqNmRGZEmo06HYrHLMiCswS3Zg60slzjZSkLkKQAchcUj6Fi12O5eWSplI9DUSTcYDeV2Pv6/5gInTX5c5vghz0DSLwr7pfWhIVKww7mQIcRk2LoSpxv8hSD2ixiYe6tJv+y4LzhEArjEqoKgJhZAvCmWYGhACO3nxKhYatRcUgPfRl4MU3iaCGKS7UgMG2m8GJVI7y97c/SXLL2cWyLfsiGPtKpJJy6OWAJAPzi2EfqSZtpLiEbZJp9bXRiKNeBlGCXlyE7f9guAzZcPJxcN19LdUlMzMn9lZz1UOsI7RDCIwruzWt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(55112099003)(22082099003)(18002099003)(56012099006)(261022115727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmRxRmxHcFZUVGRKS2tQa3dsN3g2WVBLeUUwVHhrOTE1R3RWVzlWK3Q0NlJn?=
 =?utf-8?B?Vm1CY3cwZ1RSQ2FyTHNPTWlHVXYvS25BU0gyLytlTVI0QVovQTFmeHpiYzFK?=
 =?utf-8?B?NkJSOHJjUW5nUGFzdnZpNC9BZGxjUnNrY1dJWXNsWGkxcWNsc1YwWUxtWDlT?=
 =?utf-8?B?QUZPMFdVcFhQQm9EcXBuazZtNzhMb09JbDhRa3d1OUlBclZNWHpYcWUwbkVR?=
 =?utf-8?B?dmFqZ1ZTa2dhNjRyNFQwVkZxcHJ3QzNKcDR4WDV3dERmOXBCdGR2alhBL0h5?=
 =?utf-8?B?Umx0UUlZQVpYOTIwVTdsekM3dXRJUW4yOGpTaHVyQ1ZKTkZiMkU0dVI1VVdL?=
 =?utf-8?B?WFdhRXk4aE1DbGVGVkhweTF4Rjl1NDlPT3BLdmJPTHVualZmM1BrT2xBeW85?=
 =?utf-8?B?NCtlcVpUZE9XU0dkRnljRHZQcyt0NCtrWWJxcnMwdjRlQ0VHTmk2V21uQVYw?=
 =?utf-8?B?OHMyellLanZuODBPMUhvRlYvWnNxU1JYYm0vNlFLTDRiREU4eGRNWGVjRjY0?=
 =?utf-8?B?a2VFZjlmUHZzS0VhdTRMcHhiUXp2YkRrV1doNWNLMkp1TDVXWkRMVHpkN1Bz?=
 =?utf-8?B?WXg4Vi9NZmtKMDI4MThmcHZ5TFZhdUF5dEpvM25lTGpkYy8vTGtuNmVrUjFE?=
 =?utf-8?B?ZlVDdTFmcXFkVzlYMy9zQ2lTWE1xMzh4a3BrY1BJY1o3UkhHUGFLZU0xeEJF?=
 =?utf-8?B?bERWaFhydXJ0OHE5dE41VTRyUkRYVDBWNDNINFN2aDBNSm9Ucml5MlVFTXFt?=
 =?utf-8?B?S0UxcGRlc2VpWHIrMlZXNHU1U2l6MFZjcVpEbDhaNEZqM0gxMS9oNGlhcHdE?=
 =?utf-8?B?U0IzbG9ocFhkelJtTXlQb1FnVGRhYmJjalp1VkkxdUtUbSt1dm5aTVNaNkRS?=
 =?utf-8?B?bVVHcTdPYzU0VFExUXl6M09waE85OG9ycXhpekdoS3VHbVk0MjlNdVVFcXFy?=
 =?utf-8?B?OFFLNTN5SUM3UDZNZUxPMUNacmFBTStyazhwSVVPK253YytIQjdyR0pGQjlL?=
 =?utf-8?B?b3p2aGVVS01QZ0paYkJrMnRYMWxYRko3ay9BVFhIWFJPOWVjSEhaeVJkbVgy?=
 =?utf-8?B?TTZBNy9Sc21KV3J5d2xQY0lwOXphRGdNd3J1bTdYeUYxbEIremlnR2NORVRp?=
 =?utf-8?B?MnQybmJBMCtkWnlYMHdTNURhbmJ1QVhHdjNMK0gzck1qSnN0eTVXMFZLZmNU?=
 =?utf-8?B?eWgzZjFlTTcvaFNGNTJzWDF2OExLSXRReE11amxFeG01bGFmVzJjWEgrdTBP?=
 =?utf-8?B?dlBFd3BpNHorbHJPRlpHbWdha0swRkdFcG1YZEFvM0JuZm9nQXk0MGRQSnVY?=
 =?utf-8?B?dm5DUDBBQWRCSlByWitxK0g2bjhQMktTdE5jZ29jcnpBSG4xekp5YjBGU1Q1?=
 =?utf-8?B?NXZSTFZKamRGYkI2ZDFaUkI5d2dJTkU2WlhBbjYxVm96dVJINTFzMTUxYVR3?=
 =?utf-8?B?Zk9UejA5S1g4aGNHNG94Y0xGblZpVlY5RDRpQWtqSzZTYkt0M1N6Yytsakdv?=
 =?utf-8?B?WnlTaEtuTjVBdDdRZGhyK2FjM21xWWlEaFFYU1VIQzVqalI1UWNKcnN5VjlX?=
 =?utf-8?B?TjdReVhZK1JOWVN6emRCcGVkRU9sOXY3Uk1tM2p2Z3hBTHJrWk8yb2RiQnd0?=
 =?utf-8?B?TStvbDRVakxSWnBKQm9NbVoyNEVQNmVOZ01ZTWRvSWMyRmR1M1JkOEdTbzl2?=
 =?utf-8?B?UlpSYWhRUjJnd1NEV2d6ZnA3Ty9XL1FzRGpESXBuNW1CaTN6SFZZU01ndFJk?=
 =?utf-8?B?eUZVOEx5YmpDMlEwR3VqNzBteFE4cFFubHpCMnVUa0RacCtxby8xNU5iNHlS?=
 =?utf-8?B?R1hwQk0wZUZlcTBucXVwQTgvOHNCeUx3TFNQK2RhTDhLbG81azdtK2U4UEwz?=
 =?utf-8?B?dTU4TE94TFVnRmZra0JtRDgxRTZ6QnkzdzhkZmFFZHNLaVBpU2hLWjgyc2t0?=
 =?utf-8?B?UER4MGVFem0wRUFJNTYydlcvcDNDNzgzT0tGd2RFVGh6cVBSN2U5RFhGVW5C?=
 =?utf-8?B?Y0xhb0VtUHJ1V2tsOUNoVGsxVXZBTDl5Q0twWmpjU2pSckF3Skp4a3IxZWds?=
 =?utf-8?B?R0xLMXVJblhIVm42dGVTWm5wQXFvdkNFclVJVWhwN21RbjdVWU9UYmhGZStG?=
 =?utf-8?B?OXBLd1pOdGhDbEgxVXNxdFNoUjluL0ZjMjR0ekUxbmMrTmowUlduUU1lVWd5?=
 =?utf-8?B?WnMxbkhSTzhab1NZOG5lNk1icmRCcEQzeStObDl2cEEzaFJWTUFZaUJzWGI5?=
 =?utf-8?B?di8wQ2d5SitEYzN5anR3b1IrU1MxdW5EU0NCdGJ0ZVVmWm5PcnNDbzk2UXRm?=
 =?utf-8?B?QzJpODJVYVlGbS9SbWFrRVBoTk9lNHVCRXArTHpGL1dHVjBHemd1QT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e463b77c-82a3-45d1-8834-08df5b7ea482
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:12:39.5598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EnbDu1QfowwBTnc6/zpNGO+pJHpXJuqFpxro/FAMhcMXKr/4xN7d3aqSogpoBrMUOSiZ4niY2a/erysU4K9LzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8728
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 14:12:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25423

On 14.12.26 09:51, shivanand.kunijadar.v45@mail.toshiba wrote:
> From: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
> 
> From bookworm, ChallengeResponseAuthentication is replaced by
> KbdInteractiveAuthentication in sshd config.
> 
> https://manpages.debian.org/bookworm/openssh-server/sshd_config.5.en.html#KbdInteractiveAuthentication~2
> 
> Signed-off-by: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
> ---
>  recipes-core/security-customizations/files/ssh-pam-remote.conf | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/recipes-core/security-customizations/files/ssh-pam-remote.conf b/recipes-core/security-customizations/files/ssh-pam-remote.conf
> index ea120b2..c2ee1f3 100644
> --- a/recipes-core/security-customizations/files/ssh-pam-remote.conf
> +++ b/recipes-core/security-customizations/files/ssh-pam-remote.conf
> @@ -2,6 +2,5 @@
>  # SPDX-License-Identifier: MIT
>  #
>  # Enable PAM configuration for Remote Session
> -ChallengeResponseAuthentication yes
>  KbdInteractiveAuthentication yes
>  AuthenticationMethods keyboard-interactive

Thanks applied (on top of the security-image version limitation)

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
