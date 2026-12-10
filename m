Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24449.1796919203581679789
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:13:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=z5WEsJ9C;
 spf=pass (domain: siemens.com, ip: 52.101.84.57, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BhjOgkID5rp2jxlbhwCloxs9fF3s7FTjdWMEmaKgf/HkZN4aDYLSGp/kI6uHbaTdoK7Tjo6R4ACRnfyBVt8AHyjZ7Zl541amjMsHUTvgvXHtRHClk6roka5bLPCDCfCRTAueVKOQRs+CQG0OVbO0H8Y3eT8wu0Cs7WJwmoMvEjNNKijO+qwjCsGpK5DfEy3LMa/nBLoEHLXZTO6n5nvBj0pFpMJ/rM5r1Ul3SZYy1dPRmabuQtD12Q83NHJHDpEfir2a/i0kiKgDXYwaqS/y3AGpSHR1oaWBm+c0pEmBpUbEtOE8pdQ1oaLs9ZZ3gwKAuH6H0V8DlWMFwoYap2eeBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubsY96x24sC1NIu2Zy7DJQsNII5lx9W7qmmZd8uBRX4=;
 b=TFBnZjRFG/xE5ouSieytPyjQz48XlCVFnCwVvoof45oO+LlfQIf2qGcTqL41erQOl6KNKzHpEqiwkI953yXO1jZj09VAD6y12N6NiHv6t6BnpFO9Pfm2VsdUIrJnE8C9YoRX4dXX1XFZnvEaMYpQjz/3m+ZDtxZyUgrA46CB3797omIqUGfu3Jn8NcO2cd/Qxwp2pitu2siwWh6/kMt+90nBErM2FrHbHor78Qc8Cx25Nd5aDF/yIDx14mKdGsVjNEHptR1Mr4xUR8MPWbNsG90vG/rFY4vn1C2sSMA8QUBgyCmfx7CMPZfAjl+k0YgpURBjKTUbGteqOctxfZFcDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubsY96x24sC1NIu2Zy7DJQsNII5lx9W7qmmZd8uBRX4=;
 b=z5WEsJ9CNgSq+fqYvKjFwAqVf30BLurRqL+Pd3J0Vem9yj7FdAQVGLM6Y9zMavCiQgr771X9efmDMMOidW0v1UvSnjBT3WJAAmof/Um6HhCMrTT5uToxi9LHWT/2M8pDWXBcY/eWsGLGitA0w8D4oG9jD538rsIECZ8Nzq3Ly8ZtCxJ8i0cdS82fU7g3Y4JnpuCh67NgQrRqKUi2O0QsNZXS1P7YPSHDw1gs/53AR4iEJYjYhtPgjfpeyQSG7ezJCZNWbMDqaQbwhJxLxT6iIAgst2qMnGNQQTD7uyBCsXP+sT1KGAZSvL5ElpS5mTYh/SgpeZtr5EEklBk/vw1KAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DU4PR10MB9022.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:13:16 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:13:16 +0000
Message-ID: <c72b8883-fde6-4f9e-9909-17c98870adea@siemens.com>
Date: Thu, 10 Dec 2026 17:13:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 03/10] ci: make the lavacli
 image tag configurable
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-4-quirin.gylstorff@siemens.com>
 <036cc1e4-8885-4526-aa9d-b497b3675e49@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <036cc1e4-8885-4526-aa9d-b497b3675e49@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0144.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:95::15) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DU4PR10MB9022:EE_
X-MS-PublicTrafficType: Email
client-request-id: 14fa993d-c4a1-42a3-a3fc-04911ff64f45
request-id: 8fc11993-1f8e-4a4f-55bd-08df56d87f9e
X-MS-Office365-Filtering-Correlation-Id: 8fc11993-1f8e-4a4f-55bd-08df56d87f9e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|6133799003|55112099003|18002099003|22082099003|261022075727099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: M6ACHNDwd6PpjVHOZmdJ22HrYastj6UTVtK3pvb0uj3yJTqEUpy9AvAbcXPDesi+XcMMtE5sOyVcrot5GFE4vKwGvfb6I7hFpzhBBG1NR+8KAmoq07jACKouwW2gGUtSVZI0mVONQo3UQ90kb8Xinc4NnPOOeLBYVGSPo0P7rKQ6XcEDwUJ/mmtLiO7OY5a8OxDhMfAfwSLe1MKeKO9UcNv0DA5keqYmOaE5nHts1q1y+rO7FCj8NTSvsn5xnpqHwDLoIqnpIgq/k9rBVcxyvOo1xtfGKZMm9lSOMaspVtP2DApyi71qE3gltCNja0iGLpb1yf2A4fpOB4CTHE4TrVhZ4+wckeaKbdc5iAeCAvfML6IXnhgVChlHAjxBFph6w9cb6Gc1rKmTOFEealKdneqzNW0jmK4ym6kZWq/FUNmsCrxmg/mWf3Ak9KhWrb6CADaap3zSSoQ6BH8t9ffQ0yiQywqkdjvGNVyYoYkIO/Y/ExKrsz8c7gqieK1VlAXvhUoX/SMN4JAvEOlgUHPGFge6P2wwI1MUEU/Ff3U3E5ltdzd++4FzHnCrw71Jz5vzCzSo+OUiiMfbrsJXy4QSAneBpq8dYjM1d5P7ByXukaplcBX63V+2HWLlaOykGwfldS2FS0eo2xf8y7sVbQud6uMvr0yk3tpisONvmv3+zLE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmdzVFBVUDRyTTBDSDJvNURyYzN4V2pHdjJMTHVER2NOZ21wUGhnNlNlUnpr?=
 =?utf-8?B?RHl2cmZVeG5Od1JKSUx6MWI0KzN0WVZJYXphalMwUjUxSGN5ZUQzV2V5ejVX?=
 =?utf-8?B?OVkvc0gvTWFzT25ZZ01yWWJ2UUtpZWRUOFVlUGtpY3hIcDFSUWRpb2grbHhw?=
 =?utf-8?B?NFZHOW1LWTN1K2VpbXNZMy91NE1VOVJzWVNCaDBxWTZ2aGU1VDhneUtaRE5i?=
 =?utf-8?B?OWptMldHRU9oZk9ZZTBDaFpnZytVenZ0OUVjaW05MmJFRzVxWm1FNCtKR2Fu?=
 =?utf-8?B?VG05STd6MHU4WEJSUVZQZGhsc2pDcUdSbFVCT3lBbmo0c1dNVEYzeWErYzVq?=
 =?utf-8?B?UW5iVzRCcVo2TjFXRnIyb1l5TEVWVjZpUDJNMkNrOFpOTmZHamtBWkw1azV0?=
 =?utf-8?B?U09PN3I0cERma25YUTVYL3p1bzhPOThzcGRxM2tVMHpaeWIyaFdmQWRkUzYw?=
 =?utf-8?B?ek9kSG04VWJnVDRrRDd2NFhOcWNFSlNKM0lBVGFjbTZtY1hsTlBnYW1mR3Yy?=
 =?utf-8?B?MlVuVS8wYkdsYzhCSCswMjNiaW03QkthajVlZERRRUFvN09BOWpTWFIyTy8w?=
 =?utf-8?B?MTVuTmVhZXVnYnRrRk1pM2dzQ1lUa1dKRXNBekwxTkJDSmF6RW9pUy9ISVMr?=
 =?utf-8?B?YUVKVU05MzZZUnd5VnJtQzVZamtKRndKTEw3RWxVc0VtN1cyMHBVQ0ZPSVNk?=
 =?utf-8?B?MUlPbjhhL3NSYjJ6bFFEV0JBZUF1OEM1QUhZM2FPOGRWVTZhcXRZZmYzMlVw?=
 =?utf-8?B?SGpKWHUrNDE3TTJhdTFsbW4wLzgyaHpiazJjWjRtOWY2aDc4WTBicXJrUmFY?=
 =?utf-8?B?a0N0czR6MzBkNVRtQ0M1alFyMFd0SVJtcVp6OVJzQjhONUpPaTRjcnM5Z21S?=
 =?utf-8?B?MUc1ZWNSZ1locUo1d2dMVjFPVThDajdPUkRFTDJPZlJ2eGZaRThMdkdaRTh1?=
 =?utf-8?B?NWVxeXRrRURaNitqYWVoTjhYTjJUUlJlRGw2ZFFyejQwU2liSjJ4THdWMTBx?=
 =?utf-8?B?OXVvbVN5NjJNUlcwYTF4SUtxSitBRkUvZkFoTm5ibEdzQWZnYTZjbHNQYkZi?=
 =?utf-8?B?YVcxQUdJUlFuQUJJN1ZtOGcySzdUY0FGWlQ3R29hejVrNGxpMnZLeU5yUkVw?=
 =?utf-8?B?Zm9TSGRqUC80eGFOSTV3VWpacVBMdUhsWDBza3ExWDBWWGwyV1dpUWhpaGsy?=
 =?utf-8?B?UWVETXBiekh6UzdVMWdDRmpuQlA1eUtxdzVkREFLb0NKMUJWZjR4eElwS0Zh?=
 =?utf-8?B?QU5Fb3JrMWtJbjYvR2lqQXZldm5RQVhoelAzbG1TUzdFU3pmeXBoYzJNZnZn?=
 =?utf-8?B?S3hLb1pVSkROR2t4ajBWQUdhYnA3VWNuNzgzb3BmekN0T0tZSXh4WnVoZ1BR?=
 =?utf-8?B?SU9BRE1La1J3S1B2bHNOSWwrY1NVb3lQOVBJQ1hCL3l5R2w5QytCS2FvZGp2?=
 =?utf-8?B?aEtQd3VwbVl0RWxPNzR6M28zOENBVWdFbXAzdDBqMCt0SGN6NkRCOGo5bWNo?=
 =?utf-8?B?OW0xMXVaNE1NSkpxWjVvbzRtcHhtbTYxazB1Yi9KTGRTMVVBSGRSQlBPcVJh?=
 =?utf-8?B?TnpmU1dCdUZWVFk5OUlXYXZGVXFKaXVKTW9tSndKL1NlWDNTdll6VzdFV1F1?=
 =?utf-8?B?VmxwMjdKT2xEcURFRXAzcUp2Z1BvNGtpVloxMEdBdFhxOE1QRS9vWnlYWE5u?=
 =?utf-8?B?SFhLU0N3M045U091WVBPbDRtaGxzV2NxWldONlQ2NXZYdmxXY093alpsTDkz?=
 =?utf-8?B?RE1zZkpWaWtZaEFtdTUrYmd1d29rcUtIWEFIN0lIRWQ1M2dqOE83UTMrRkxr?=
 =?utf-8?B?ZThzK1dJNk9lVlp4dVBCQzRqaXhsU3RqQ2lNZTlNU0tXclpFZGJUdVVOSzZF?=
 =?utf-8?B?c3QrcWtUTnFEOWlLZEV1WHBSLzRmbkF0WjFiL0lDd2FIOEJVZS9XajgvZE4v?=
 =?utf-8?B?MWNCQ2xBSUF1dmJIWXhLSTQ4cS9EcXpZa0hzMmprSW5zYUIzSTBiK3pSeFc2?=
 =?utf-8?B?cU1RK3ZUeHVFc3NDZFd0THM0SHNtdFFLYlZGWUxlR212SXJIZ3FWcmYwVGVL?=
 =?utf-8?B?bEU4a0U1eGVsbTZaUjlrVGVValNOcEpFNVBiMU13WkRLSzVMdHRPQVNiQkZo?=
 =?utf-8?B?THp5RkFOS3dxRWJ1NElLaHdNY0hkVW9MZkFwbjBKTHBSVmlUQ04xVFJzTDdV?=
 =?utf-8?B?TEZiMkd2ancvdnBtZDAxTE9ONGF1TGRRQkF2M0ZkLzdoZHowUG1LUTVsQlo5?=
 =?utf-8?B?NFRRa0UvS1N0eWYreUJiUm1pdXI4V3Q1THpkaTBBcHprNk5QdEdBaDM2Mndp?=
 =?utf-8?B?Wm15TGYyRlFnWVJtU3hlWm9yTmFxZ1VYYWYvSUlxdEt0Z0l0dk1QU05GSGkx?=
 =?utf-8?Q?1imGB5J0LRLApOIQ=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fc11993-1f8e-4a4f-55bd-08df56d87f9e
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:13:16.4862
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rfpoAJ273KjmWrKaDq81FBIRtVcrasTJzS2IU1T/zWz6auPyWOlfvlhMXUFrsHcgNIZCa13r7YURnpCB3u8y8O2sjAfla8zpeDYWEbTz5qo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB9022
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:13:32 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25333



On 12/10/26 4:25 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> Build and use the lavacli image under the tag LAVACLI_TAG (default
>> "latest"). A branch that changes the image can then publish and test it
>> under its own tag without replacing the image that the other branches
>> use.
> 
> We just solved a similar scenario in OP-TEE by building the image as
> :testing, then triggering a (sub-)pipeline to use it for the first time,
> and finally auto-tag it as :latest if that passed.

Should we add such a automatic update. I would not always prefer it as 
in case i want to test something and don't want to pollute the latest.

Quirin
> 
> Jan
> 

