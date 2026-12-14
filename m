Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75026.1797254869068575852
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 05:27:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=G+y+LZPu;
 spf=pass (domain: siemens.com, ip: 40.107.130.64, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uYCyMXAu3gtIQoyJmf9I20YWrv4S+cInmBAG+rgPyLk1bOpid9WHumhL4Dsyyy5u4MIgK1JC/iyIi11BT6DTjmPBEycb3FIkA2uiXFnQ+7eM4GnnES6B8bHgEucVd7pC/Y4EwpM/3ycJyTqB4GDEWlghCQayfIXG+pDTcZPN0zWQyO7ghJE76F9Kp8qx/0hDNXuUSZr5i5jWRQBuIB2W2E/4LM07UNW+1ojnZ9V8OryIV4hQypIGfYE5yQUvd/8mqEyfkaT+Xiq0XPcJE6BJWfeu1oRZyMAubJ1ibhaN/AIBosIn25eAWf4xVczwCejoz2ED+QkRn/ESjNctGWPgMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ytD3LccPyo1tDHuoR0VcuLdJl0PM7yphhPRM6NwEYT0=;
 b=gdXCzsPeuPsn8u9rqXTrvBE5zmnRZOHOUeYmnj3w57LktvPTvsSv4Owy2FuIk3MXs2FyY8WpBpF1NjY7ORedX2Pi5JUlvbazYdSkveZH5AGNZWsyV/Ju1FXAialcdGUmlVxouHObvtzqNkoZxaNi7MGFSkKRSPZgaB7WKSXMEbmVezQfKREmYl0a93bP6chrVpnYldEqXHviESAv21L7to7I8mMLXMjcTsNfF6QbS1cqTjbTi7OCohWZB3K9HJ66rsCy56NearY+N/c+R1SZC1X5ZM5mcM2NRwj6gcebDGMv0TBnjZYHg2A5jVCtShqoQgFagohYxdU3W8TkgAKZ1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ytD3LccPyo1tDHuoR0VcuLdJl0PM7yphhPRM6NwEYT0=;
 b=G+y+LZPuskMLhv0KO1PsbEuqyufTBuR31ADORwCrEngldyD3bIn8H37XnJWtt9saEtsgUaCAIFKu96TqqLaFiWcoxVguGo/JVKMRNWR8xMu0uzpTjShGE3/8JEtSSRCzrqUOWT1YlfRWfel73LxkJU3eT+40YzwX5D6WVFYF7f56S/QOsSN4pNVupMOsraq2Qdbkzt/xzU9/6SpH2ARfV8209Asu2W7PJEFWOhRvFc6mGiGoOA52bJZTwSbPJ+SAQi5cSKQYifBp7GfIoti10RVmTjS4QdecPyyU42tyJ6FwmO9u1EIHwXTFHlCACONOCSEdx2ZZeTAC/WzcDLlg5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI1PR10MB3295.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:27:44 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:27:41 +0000
Message-ID: <26f41087-138b-4ff4-8160-190f5056d4b3@siemens.com>
Date: Mon, 14 Dec 2026 14:27:39 +0100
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
X-ClientProxiedBy: FR4P281CA0076.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI1PR10MB3295:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6b3dafdf-3205-47a8-84a3-6a66e9e96445
request-id: 7297e372-1423-4ba5-3cb2-08df59e60746
X-MS-Office365-Filtering-Correlation-Id: 7297e372-1423-4ba5-3cb2-08df59e60746
X-LD-Processed: 38ae3bcd-9579-4fd4-adda-b42e1495d55a,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|56012099006|261009223027099003|6133799003|55112099003|18002099003|22082099003|261022115727099003|261022075727099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: OvmqkphMaDMeLUSdlmNaw/RkxAX9TlI3sc4DzaHDv5W2N+u+3hQ5ea3+WUUKsnty+532qx4BmacvKPRfmvAZbEVB3okkRTyQgFdw6C9MddLQ50Q+NibmKAkMu+KmJreWr4uJpl8C+Hp8xqWYTWuVjRWIYryczFsNvWv/L22kmG5XT4jo4tztfmfDMHwlZOx2yK21TvmJeoGAsNes3o+TMQrltnID/Yl8AuehDl/zYnqxJEkZaavUbLexh/E431yNY7xonv/mFdlF2DcMVqpBiGZSXpV1QGlzwvq4StkzXKO4/ukaxFxEceN3Qr89x38DmbDiy/jMnLPgLszhYK+ZkOx924q+b4velg2mMrJYB1SgaWgwkTDidEzVJgRVdWbx5Zui2QJ1UycAc4N0M5Pw8Xyq/9q/tDJynd8s1k9CA+3rb7KhEjy7fTEM7snwAvOhnURIhXn6D1eEXMlQVux/Rqd8jEcxXP5z3fDWRsafR1u8vgFYqpjV4wydAQaK2E4P1uyrhrBWD+uIBDVcTBlzngcXD0uyywhq/SiWC5dJ9F5LFQoZXiJN9jdwCd1V+Nyi5jqdulU75fuPAmn8tcYskb5QCwPwvWj0b4J1wX4v3EiIWATFNwu7PrUNvY8cHVzv
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(55112099003)(18002099003)(22082099003)(261022115727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TGN5Qk5oUURya0lqdExXZHJyWHlxLytxRm80OXF1UVVVV2V0aWplRUo5Zyt5?=
 =?utf-8?B?djgzSi81ZlU0WldjTUNIZ0s0Y1BqV29XTjA4M1d0cm9jRElFZVI2Z2J5eUVC?=
 =?utf-8?B?dDBWcklGZUdmNkt0ZGhUMzMxa3RFZGtXTXI0TWFDRHZMWEtGQkR4RTdlZjVT?=
 =?utf-8?B?aGVBclRZelc2c1k2OWpSZnloYWpTRlZvN2s4MGIzcG9qN2g3bnEzcVpFYmVZ?=
 =?utf-8?B?WGdoYWJjTFR6c0RibnN5UXRRZ3NBc3l2eURwNkN6WGdSUUtkNmpaNFY0NjU1?=
 =?utf-8?B?VXdDU0V4Znd1YmhGU3pOLzBTY2dqY2NRQm1kVTVWZkNIL0tWN1NtZVJESGVZ?=
 =?utf-8?B?T0M5WVJhUU1aZnJvM1JONHo1RVVMVnNWUHBqM0hIRjJ2MnN2MW91TWtqcjdR?=
 =?utf-8?B?amhlSUZ6L0JDQnUzU0hPSXZpUXNNM1dhOTFDQ2tLMzVsTm1aNWo0SUVRWDlG?=
 =?utf-8?B?dCtpN3draTF0MFRTaXlqTHJtaXluM3ZYTWluejMybStDZ0tNU2xVUHRrUXll?=
 =?utf-8?B?TTNDaVo1dkZ4a0R3dHJyYitEUzE1eXd4WnM0QnhjYzdXSHNtaTArbE9IeGNL?=
 =?utf-8?B?WXJCK29KckNXQ3oxMUZWbU11SlpzUzlLTnNzNUZGVkRoejFiSkIrM1Awd0pU?=
 =?utf-8?B?RWdMcVR4ODRDNWFyWW9yd0xsVXliU3lURGZraFlrNG1sbjZYQnozcGZTbVQy?=
 =?utf-8?B?YmFTNk00YzRWQzNadHNSelBGd2pUZ21YSXFzL2tFVU03RUJJaHU0YVhkRkN3?=
 =?utf-8?B?b25mMlpYSGw4VUVqdEdOV2ZiMXQyaUFHVDFORzgvc0lIWU82WVJ2b0hGaXEy?=
 =?utf-8?B?UDZuS1hudCt6MTNPdEFvS1g1UC90b2J3T0RLYmVHUFk0a0g2cTBFc05PTDFt?=
 =?utf-8?B?d1pCMnpJZllMZ0w4VVNVcGRZWXVKalE0djVQdUkzYks3MzZBTVZSbG9YamZh?=
 =?utf-8?B?bEp6YTUwcDhTZ3NSUVZsR1pveUQxNVEwK3lpTy9UaUIwU0RML3BTL3FWN1hW?=
 =?utf-8?B?UUh6WlpBamY1R2JIaGltdXl4WEQyOHRTRnBYVGpzU0JueWhvUTR4ZW9ydVd0?=
 =?utf-8?B?bFUzbDgwd2hzODlsbk4vQjJGbERwOHNKVUhqUGhxYTlncHBLTWVLSUVOWld3?=
 =?utf-8?B?UU4vUzA4Rzh0blIyRExmZTdVdUZ6cFFLWGNuZTZ1VXpsZ2MzVXhuTngxbGZL?=
 =?utf-8?B?Z3VxOE0vUmp3UnRXYWxvejhQN2kvS3ptVGJ2SVFVOWMrcmlrUDgzRFZXY3Vr?=
 =?utf-8?B?TXlhL2VpL0hhWVNCWFNwYVVGQmlZM0JDeG4vNG9EZEJzaTVFNVpaTEVobGlY?=
 =?utf-8?B?bzlaZ0ZSRHNCS0RSbE8zVXBDV05sb2U1c3h1MmMwMjVCNEdQZXF0LzZXNHhN?=
 =?utf-8?B?Slk4Tnd4TlVTMDRaU051Uk5NTThBTm5sSFNIMGt5MzMvclFLWW5CK3J0aFBL?=
 =?utf-8?B?ZTYrczA2dXlxdjNOd0d4TWZPdGtRL3J3NUdsUlhZeHJGZXVWQytZTTM3Q1lK?=
 =?utf-8?B?YUZSNWZ0NTZGNE1QWUhnY3pCR3NBUVFZdno3VTVDL1NSdHNLalY0RlBObmx5?=
 =?utf-8?B?aWZPUnAyTE5nSHBYalZZOUVmd3RGK3cyUjZkNkx5NE9tZkxMNXpqSnFnVytX?=
 =?utf-8?B?WktFWGFCeWxNL2wxanlPWUpvcm1uZTNuN0d6cnVhc3N2VjkwUERIUkZjNHdB?=
 =?utf-8?B?blNsRVk1SnVRQW90NUxZYUVjZGVqNEpPdlB0SFp4R2EwTkRPdEhpbUJEdG5N?=
 =?utf-8?B?Y0VkYldnajFQeXpuM1doZ2paSHdrRUJSWG84Rzh2QVFndDJ4aGJxUGpWS0Nl?=
 =?utf-8?B?MEF2YmpIcnMwektkV1E4bVAvbEpuc0ZrWDVyUnEya2ZFWXJ1QWFnUDc4UVpx?=
 =?utf-8?B?eGhHWWJUSlJ3UVE5d0hoNkpBWDh6VXZuTnNVL2ZMTnFHYmZjRXh6UlY3M3Ew?=
 =?utf-8?B?SC8zSDFsWkhYRkt0ZHYvSXhCSXpaMTJ5WDNhc1NjbE8yQWlZOVdpSmtZbXRk?=
 =?utf-8?B?Q0RBRWJjZVBET09Zb21nZTFLOS9oNWI2T3NBM3dpQW4wWDl3Tnp2M1dUTitD?=
 =?utf-8?B?SWNnbDE5OHF0Q3RHZXkxSE40NFZVVmFmOHB1c0JDaVNFYnVtYkdSS3haU25I?=
 =?utf-8?B?SmJzbTRjUkN0Z2sxTzhIa1NzOG8vVFJ5SFdHN1NDMFh1dVY1NEZjeGJWeVpy?=
 =?utf-8?B?b1Z3RUwrRWo2bGdNK29GTzdWQmNDS2R5SzVjOHdIQVJCejUrS09RcnlPTDN3?=
 =?utf-8?B?RHFoV2JkMU1lVXBVSnFmVWRUdjdaK0FIR0lySUQzdEVUeWtnMVp2enM1Wjlk?=
 =?utf-8?B?ckVuMm95d1FhUGVWM0JpVVFNR2dCa1pLbEtESUc1MnpRaDNWVlNlZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7297e372-1423-4ba5-3cb2-08df59e60746
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:27:41.0458
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q+WZiCSVZj82GmW1ixHO0e7OKw7BGc4ISFNscxPlb2Ylx0+Xu3br2oBDLraZlCVv5ONs1FumNACDYNuq5oZOtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3295
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 13:27:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25373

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

Reasonable cleanup.

But it also raises the question if we should actively deny building the
security images for anything older than bookworm. Kconfig should de-list
this, and maybe the customization should reject older releases as well.

Thoughts?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
