Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.3])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3783.1796374673875398464
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 00:57:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=dN4ywz6r;
 spf=pass (domain: siemens.com, ip: 52.101.69.3, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MpNnuujZ5rVnowCN7wPyKcWKxvIbPUN5JOOSlbAsLAfgwYFbikk3vwFroVCrahII5gfwgnVDYlm2qdP2gUymRfFCcXKQN0Q9Q1MToQ9DcuKGwdBrSPrrEVni407O1MXol1Pp93DdAbon5I5bbZlnpcxF4UrvjhQtOtrC6PlrMUsiNS25e5scqvj7OP2uIZ0R+FL/14KlND4Obt4tXddZd6uUr4cWt8P4aI8Xbnq8uk5W6Y/Hqrsz1DP9jMTxvC5k/A1R5lqDvYgFMUfkDoPLmIDf+t/R15p7hcgyhAFVOMLq2/PKJFTLwsh/oT17YZTXTlC2AXserf6XLQrRYaWsYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hBUfKMH+tPO2GVz2B9v6syuOkW8QpgjW3YAmwEzepsQ=;
 b=tIWExyqqovhj5E1KUXM1x+J1y2A665MKAg7Fo5AlpR9cs1+GDmjhCBnwc8xdI7jbOxyMzjg0jk6N0LuVw7F0LHr1FOtSSceKzd3lJcRPHImUditXKdVE7qmc7G7+2Jt8ulOlHI7aE6n3wFXD0GSANe0m933OWn08JoS/JYiZC+OAqs70cvUtulMKiOjZsnA+0mvLAOCI0d+VjOZPiFgVabSDplAxu8du51PPWEF7SQUoeoKMFCyunc8W7fHfHCiaUKaFnSJQRVcKEEDAVGv1eq7mbNaUM8Ie+Ds1EhR7g2WOL+CApaSbIR+T5Rm6tCPgaMJe0nuNcdjCbx2zyyB3zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hBUfKMH+tPO2GVz2B9v6syuOkW8QpgjW3YAmwEzepsQ=;
 b=dN4ywz6rbHzllzYzdT7D2g20W6yoAzwNSm8v8P3YVysQhp65VWAHXFX/N+eL6HE3j9jJpZLfplupbrGfNj0UBTNeQZ5icqn/A8FVfBB7sOShogQI1naveCxAhqK3wOI5sVxD1i9SxyRbjxCcTCO3pshTouB76TC1uid6DrNfJiupgBslpap1LeG6EkzpPtW+I+b1z/Xw0oX5WGl5haWMUTtlBw6QTehjx8FIQq5GVqDGMoKZ7Amm0pjp8848yaNQVhQBCb3fOd3UFzGHujEAwYSGuE0rMAYZg1mgQHREdG6k4gyKbwbM8VtDN5teoa7HQDjcixPAim7+N3h19QycLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by AS8PR10MB7873.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:63e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 08:57:48 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.004; Fri, 4 Dec 2026
 08:57:47 +0000
Message-ID: <f66dd352-a43b-45bb-8e22-8926d70e57dd@siemens.com>
Date: Fri, 4 Dec 2026 09:57:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] Kernel Vulnerability Triaging and SBOMs for CIP
To: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com, felix.moessbauer@siemens.com,
 Quirin.Gylstorff@siemens.com, negar.masoudifar@siemens.com
References: <eefa6825-b571-4671-a870-5845f8700af5@siemens.com>
 <TY7PR01MB14818BCD8F8908842A4C09B87CD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Christoph Steiger <christoph.steiger@siemens.com>
In-Reply-To: <TY7PR01MB14818BCD8F8908842A4C09B87CD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FRYP281CA0010.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::20)
 To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|AS8PR10MB7873:EE_
X-MS-Office365-Filtering-Correlation-Id: 97c716a3-cd72-4742-4a09-08df51e4aad9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|10067099003|55112099003|22082099003|18002099003|261026121527099003|56012099006|261102123227099003|261021121427099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 1DNsNe2kxgeBuORrTfF9PNES+u8YAGvic+DR5p2KFvFMuHa9A9hE/t2MDGjZloKO6HyMIhVHPnlW/ty8XxKWkAJpOXIqsbRB+mWOKEOL+NFBsgC/tpcgGCvx0X0Yifz9pZodG4T6NxtlpYJ7C99+22MNX8LIzF/RJSy17fkQQt1HfmGIi7yxR4DI87WnVZGxSl1hDfJDP8JTMsqosS2ld3ZdDArnlhHf8RE5c/L0fWxcmcmSYTbClczXIkqEDGhKmuT2YLd+SWzWdMHx/YDt45ATafuLA1lKmkgqgEzHEbN480tAlHnMnx9osre4TNGIhWhoTT+nsDQBWDANfztrJGfRDXkkcHBfqf2P9U93f2B2Iv80X5qSqe4d56k7q27Ym0K7H6eq0mWVMvWZDT9oWDsKa7oAqOA6tfSMM9mICw/QEpQ9AHZK7n4q3sldrBsEWyUMHXleTlV7R/8msPmRZDcThIugR6b8a/F/Y0GcC0wR/WOM53kpI+pGEapb/+RjJ8kcwMLDcroOh0kvwr+oYzRluZwdG+O8O+bNBftQlB0ffxqt2zgkENqAODSJO2xR/8FWarJQ5nyjr745yE2ZQOaVxOHRerWlBdUqEIaRIB+ayp/P4UGZQJ+YvfOIWSQBBiUNwASnfCNZGmvnYYcL91YqtHMJL1PqVqyxwpp7uYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10067099003)(55112099003)(22082099003)(18002099003)(261026121527099003)(56012099006)(261102123227099003)(261021121427099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1JpaEJZREw0RW44ZmgrWVd2Nnh5UDVaMFJvM1ZzK3ppWXhFM282UzBxR2Jo?=
 =?utf-8?B?R3pJempBWHYxekllZmVLY0VseW1lTWw0MDdyN0FITk9UdFdIbVBadVRyOXpG?=
 =?utf-8?B?dTJjN1NuNzAwYnZ3NTJFUHl5aUJTTGRkL1ZHT0hCalZnV2NCSXYvbG1OTGdt?=
 =?utf-8?B?VGpXMHFTT1hubmFCVnBFM3d3L1VnQ0Y1N2FBQVEyQ2gxZ2djcHBNaWJlampq?=
 =?utf-8?B?SVZTb2dDQUE1TTBjemlwVFpMUXBibmxmQzNlL3VFNW4rQnd5SGZWNFA0eW02?=
 =?utf-8?B?QitLR1pJSS9ESmtJNW40OUVrODFBVlVLTmhlVG1rTHN5cVd5dlVwcXZ4cFFk?=
 =?utf-8?B?Vkd0dHBBL1dvVEFLREtIMlNyQnlaMmp4b1RDM3BqbWMremtLKzlOMzFoTFZo?=
 =?utf-8?B?a0JkcUlYT2RkdWM3VnRncWd1bVd1QmMwMVlCOE1UQU1FSHh2bnBoZThKL05a?=
 =?utf-8?B?Y3Z3Rm1jbEdScDZqZFkxUjJFN1diK3ZRTEE2LzR5R2phQW1WMUNOeVQ5ZjdZ?=
 =?utf-8?B?bzlqRUdrejJKVkduZjFJYUxIT05NVnlPQ3NaR092U2szU0hJV0VVcmdTaTdR?=
 =?utf-8?B?VG5pWXBZRkRsYXRjanVIVDM5ZnJ6NHpMN2Y2SEY1WmRMQ3hKM29YVUpqcmtp?=
 =?utf-8?B?TEhnblJnMjNHemhkNjYwWkY4dGRpQkI1QkRyelRmYjRHc0VSYm1xMEE5SFJQ?=
 =?utf-8?B?RU1BU3J4YXpzeVJ2bHVUbjM0YnpuNTRtdTVPbXNtYjBlcHpzZjhjdTdyT3NJ?=
 =?utf-8?B?cGJlNmtyd0RpUkZISmN6RDJRcnU5NkMvM0pIZnJOTmRmNVpDRDFpa3dpZ2VC?=
 =?utf-8?B?YndOcFNqdWNPUzhsVTZSQ3M3MmhzcUE4UjIzNldZcXdPYTM2YUVPOTZFU2hS?=
 =?utf-8?B?eHlIaVNVL0N6Z2lTZ2dFRGc0akoxcHRxY3ZZbGRhNFlNRElEQ0dXM0lpRTdr?=
 =?utf-8?B?bVBDVHJUS1FXTXVlaDJxRWNGWTVYMk9ONGVUaHMzUHdIU0ZDamdjZ3RHUGxC?=
 =?utf-8?B?MmErMURDNTBGVUpZRGZYeE9BemFtOE5vR25YcnhPWExoWEVLczVueGg1MENx?=
 =?utf-8?B?Q1BUWS9MakplM3Q0K0wvZFIvcWJVQVZ2QzB1WldnTDh0UHNUbDVyVExZU2pZ?=
 =?utf-8?B?ZVBnZVhVL2trQzRmekRrR2dQUGprN090L0NlaExmYkViM082KzdVeVhNQVNj?=
 =?utf-8?B?a1pESXV3ZHpRMXNOYjEraWJXTFJQY3c2blAxaWhjZHZFdXZsZWI4bkErbFBs?=
 =?utf-8?B?bW1zNHJnOUQ3OEtyMzNObkQ2VzlwSytTNWpSbG1aUHVFamszSEFsRmdpRkNG?=
 =?utf-8?B?SEUxSDBzWU01Qmo3TnNBMXFud2lzMHFVOGd1bk9YNXhzRHVWVEZTeFF3NWFG?=
 =?utf-8?B?QkUxSVI5ZXdpYm5lSS9xWGNVMGwralU1b3MzR05pOWdBSUUvdTVyVVpyL01U?=
 =?utf-8?B?NlBDQUpmV0wzT0FSWHRKL1R0N1IyTDZKSVlZeVBScXc1U0J2NmpYcEYrZDAx?=
 =?utf-8?B?VzhPOHI0eXVQQ05qZlJkMkFNMnhOS21aVEc1ZE1YWWRjczRJQ0NNYTNIeXRL?=
 =?utf-8?B?Y0VaTmsvVVMzNTF0ZEdXRmdxaXJkS3pKeWV6bTgya2Y2T1Fyc2h3d2hHNUl3?=
 =?utf-8?B?TFJId3NOQzdqNnZjQklBK0M1ZEQ3NVk4VlVhN2ttZXUwR3VSb3lQWEFtT0lx?=
 =?utf-8?B?QVJiSW1jZlE0aGMzS2pNMTNWMm1JcTJXMjRMQjZiTnBtTzZod3dldVJPeGgy?=
 =?utf-8?B?WUN3a3pvS0FtWTVNN3k1SUNxcXBHQW9ha1R0d0pjQjFlU0hTaGxLTDhNOCtR?=
 =?utf-8?B?ZkRVR3FMWEZUMnh5dk9PNzZkT1VrYVdTMHFMbGFtS3FjMGNzVW1YeVFVM1p2?=
 =?utf-8?B?UnJBSUJ0cXJWMmdqZ1BMbmhWNEJVNjkwUFhjMFZBOEd5VE1jVGdQcEJKREZW?=
 =?utf-8?B?RnJXWmJTRXlVLzNUaWJWZUYvTy9ucW1nZVZxcy9qZjF3a08veUh5ZXhiQVZq?=
 =?utf-8?B?M0dkd21CL3hibyt0TTl6emZhejNQK3dGMExCS3FBditSZ1RjZUprbUNWUUpa?=
 =?utf-8?B?M1cxZ2ZUb3c0K1JGeHBpVm9JWllZdGR0NlVlWkNvbUZTZk1idUl3VDU2dU1K?=
 =?utf-8?B?TkVSc2lqdjlUbVNkK2Z2dlFNWWY2YjdwT2NLemZqZTRZbjU2cjUxS2VSSDli?=
 =?utf-8?B?ODR0UVlncEJUNkpzSnE0bE9aVkdtTjVTeXc0dGFRQzd0VW83V1JQa3hiTUs3?=
 =?utf-8?B?NkwwQ2VGTGxXYTRHQjlXWi80b3MvU0J0STVRVHkzbWpwaUVIUnAvc2pxUys5?=
 =?utf-8?B?M2MrV1BzSE1DM1JIRlgxQ00zVXZOVXhIRklqR0wyK21pRExpOTBZMFdqZlVW?=
 =?utf-8?Q?XPEKIaKXzz+GeokA=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c716a3-cd72-4742-4a09-08df51e4aad9
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:57:47.3108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fNyI5oRTQiIevgoJU0XaTR1qMxsgVPTWHypQkHLSoIlEYFfdu9UgLM+MRVvLQtmEWKxGCyAub9kKvEPHu8yTtOy7YdwW8sX6aaUkIB9hi20=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7873
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 08:58:02 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25301

Hi Nobuhiro,

> 
> I am also interested in this. And I have a question:
> How do you envision managing the output from kernelsbom as part of an SBOM for the entire system?
> > As you know, kernelsbom supports only SPDX 3.x. We are currently in a transitional period
> where both SPDX 3.x and 2.3 coexist, and it is my understanding that many tools still lack
> robust support for SPDX 3.x.

You are right, most of the tooling does not support SPDX 3.x fully, or at all. But I expect these
tools to support it in the not-so-far future. In the transitional period I think it should be enough
to convert the SBOMs to the supported standard versions. Depending on which information from the
SBOM you actually use this should be enough. If we think about CVE triaging, which needs the built
file information, it is in fact very easy to convert it and have all the important information
still inside.

> Consequently, I thinkit is currently difficult to consolidate the output from kernelsbom with the
> results from the rootfs (such as those generated by debsbom) into a single, unified SBOM.
> At this stage, would it be better to manage the SBOMs for the kernel and the rootfs separately?
> 
Also considering the size of the kernel SBOMs (~50MiB for x86 defconfig builds) I think we want to
have separate SBOMs. It is possible to link these SBOMs by specifying an external reference from
the kernel package to the kernel SBOM, and vice versa. That way we would have a clear connection
between the rootfs and kernel SBOM, but the actual dereferencing of this reference would be left
to later tooling.

> Best regards,
>    Nobuhiro

Best regards,
Christoph

