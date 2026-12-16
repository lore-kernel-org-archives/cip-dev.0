Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.10])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13474.1797436420847056186
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 07:53:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=cOKytocb;
 spf=pass (domain: siemens.com, ip: 40.107.130.10, mailfrom: christoph.steiger@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dszwlFlG2jMHa0Od9PPJhdagegBWV4VD7GeLxjfGZbd0/WhpwaWccu+CaNPj2FAhlbe2FzuMnSsvMfODuHfLGsQd/fBsR0qw3CqzwPExxyQX3XL87XRIk0/2nTrh26N5/7Cxgb2ccOCjLvo187yat4uSNxWH91UqCfXlczi7BSG6q8lCO00Er6X7ceRLArr72r8UBVdxOC5+Ilmlm8UMMzBigoNrjk4KMd25BmkxrmKy+gmruuaYNp8qzQrny7855gWWqsScYW1dKA3gMEmFNVVS4gs3BiBvAj0bGRcHReblkFc8lU/kbu556zePOKJGUDEeT2UHLraVrGghaowtwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vPFo1Fy1GVHGoO3Ok8Ag8NWtuardbLJRTe/gKpLPvsQ=;
 b=AYuEecY0PccpK7hh3qeEtHFhLSL0PNRIKZ7P7dAKOZ+RnJ4OaXn71sIWG9pdh1qrLr0fA+wOd5wfv8jTrB6sVMCG1iR8dipzjal+PxfY3+f/968q31lPClMOHZBUmm4tVF8Er6y2BHLVCpilKV65zE/jGSjJ51y3zHy6SYPU2BRzdWHSqxQXafCNyFIEoHWKJ/GBVFSMGd94jEEwf3oRZrIlugvSgeWPuoFtw/SGDSbtzs2q1RBF+EjFD46GngY0+ir6cv4Cou0CIiToC0XD5BfF/9qLYfqkbL8sS418jYR05gXTQsRMuuh7i9omSsckPtWMAcaUll4iFvk4Fp8YOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vPFo1Fy1GVHGoO3Ok8Ag8NWtuardbLJRTe/gKpLPvsQ=;
 b=cOKytocbm/EPcVhbpzUfIy6noihJy0uOqqOQ30LH1k92F9VjfuETS1xkfT+OI7l27lxy0/SUAFK2U4+y3eMvXVaUdmm2DWHqFhtBTjXVrFOX5QoWqNIgn0DZmMULPsd11SOjrZr8dpv2I2eacXghnyCBzi6Mts3MHKAmAphaErUOBH2pAaJBhO8XdDYIEnWhW9RTMqS21p8Ns18rfpizwdVbYlrcITghUxpaMjRwkh8fRkdkY+i4nyk39LH5XMoBpaSCqSjKsgI0swynlQEzDTgeLneKx7JfzgreghvwXBTnjY6jsvOY6OL8vP5i+ylouSHfmy1fD+P/G3InYm6XKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6cf::9)
 by AS8PR10MB6723.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec
 2026 15:53:35 +0000
Received: from AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7]) by AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a827:e723:4265:20d7%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 15:53:35 +0000
Message-ID: <be991864-e415-4dcd-8f38-e0b8a972ed32@siemens.com>
Date: Wed, 16 Dec 2026 16:53:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [RFC PATCH 2/4] kernel: add kernel SBOM series
 backported for 6.12-cip kernels
To: Dominique Martinet <asmadeus@codewreck.org>
Cc: cip-dev@lists.cip-project.org, jan.kiszka@siemens.com,
 felix.moessbauer@siemens.com, quirin.gylstorff@siemens.com
References: <20261215114130.455776-1-christoph.steiger@siemens.com>
 <20261215114130.455776-3-christoph.steiger@siemens.com>
 <ayIAdujQr6iUN6K5@codewreck.org>
Content-Language: en-US
From: Christoph Steiger <christoph.steiger@siemens.com>
In-Reply-To: <ayIAdujQr6iUN6K5@codewreck.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0076.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::14) To AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:6cf::9)
Return-Path: christoph.steiger@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM4PR10MB9423:EE_|AS8PR10MB6723:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0796d8c0-e81f-45d4-bd6a-ce9a443d9b5a
request-id: 273292c2-d7f7-4e3a-8341-08df5b8cbe3e
X-MS-Office365-Filtering-Correlation-Id: 273292c2-d7f7-4e3a-8341-08df5b8cbe3e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|55112099003|261021121427099003|10067099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261021135927099003|261026140227099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 1aecoV24XlNx1s8PYM/i3+1KlnMneV3WzTuTZ1BzBMN2cwrnZb2s99kbC1fJO5wRUySqylV2CeiaZMS4bpRLjZn8Mk3DGwaci0w6+nXledawpjPSPlIO2xL57cdQAWY+39yS5hXSOjOOCQqvKjFtIx7mSzfeLMnb5Nehc3V6Yem8r5T7TQwXQkdRYaQW7DMux/xq9EFBhfLDPi5T8Hsmtmff8qmVoDYWnkOp3qKVUwRcZoGfAFMZF75Y1SqrfzNkUmA5EAPqWUlGdSBH/Sf+6lQWzXScgSOY4aNZyIQDhhKIUe06b31F21JetPEzhI+V4JsDgWb1XZbzd8diRan8yNWl8IwX7fycV4gvJvFnShLKNTnGEK8uHeYVJkOyy7AUL8tsqPuzcE2zTZxwtZ0g4zcY2WGF/YSDimS5ZBi38Y+UkDwZFIMumpaELcXRexPRdxLnSE1aPh4fAsyE4SLWmh0mbDySkayl2zWl2K6xW9xSoN+FTHw2HtnM7v1wE+bIUYFDU7eOdToiPhaVRtRamHIHTlLbjd1EJMYwHhBjI+eQDbU1waxjt8kOaj+u5yukDqZf1qCVYercOrw+96CQPV3jsZLE3x5loHOkfvRtMDcdVSBJ2KUbGUZtYVrKrZScHh1v9uBWpGpOc3KtrGLlWi/5F3crNVubp6j43OK1ZI0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(55112099003)(261021121427099003)(10067099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021135927099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d3ZhNW5CK3dxQXl3ZVpSQ01NQWg0ZGFhbTRNWVFTVmliNW1LWk02N3orSmRk?=
 =?utf-8?B?ckZhUnBwbEdxOUwyL1EyalhkWFUrYm5qRC9iUmZWUHpadTFvd2hJOWRLRWt6?=
 =?utf-8?B?dDhaZERSMkE3WUVxU1cva1pJQ2VyRkJQWEx0UCtHWWg2Sy9XZTdoMDVLSEdX?=
 =?utf-8?B?eklDREJnK1JDYkcraXBYT1I1TXNacDZ4Nk5BajFGVHptbDZjTHpTUUZBUG1h?=
 =?utf-8?B?QlVOZ1VPbUx4YTNVeHVWQXlKNzhkblJOYzdIelhKY1BMUnFWNVZYRnFXVk1J?=
 =?utf-8?B?RFBLN3ZlaGJlUC9zT1NnT0w5eTkyRG94eFZOa1Y0cXlCaFByY1IrK2FvR0Vv?=
 =?utf-8?B?M2MxeFV6QStvZC9Wb1ZVU0dLSWd6QjFXM2QwT2lnU1FLMEdsK3pEY0c0V2JK?=
 =?utf-8?B?d3JwTzBxcFg2T2dRZnpPVGV2Q0hPTnFUQmVILzM4MXMxM1VWYzcwOWJZN1Y0?=
 =?utf-8?B?Vk9zallYR0MvTUhtTFFYS21vSXJOUkhxMTF5bHgwUUg3MTBldjl3UENneUZ3?=
 =?utf-8?B?Uko1UXU1TisrUjhWT0xjaERHMDlRNFJoUGk4ZTVRL1FSdjNLY2F3aTJxRjBE?=
 =?utf-8?B?eFlkR1dQUGZRV3IvcUN2aWc2MU5xNm9HWnB1bkZvK1BHcUV3MU80a3U4eDc1?=
 =?utf-8?B?K1JsZmVhRGZhQUhwNWxBcUdMK0FXd3ZoNlZWSU53RVFjRjBMVkMvaEIrMzh2?=
 =?utf-8?B?MVNjNTFhQVBTUDM4LzFiOXRUMndLcUZqSDdjV2t2RXNramNHQWdlcExRSDhr?=
 =?utf-8?B?VThYek1veExiN2Q3cXNxeUd0OFQ5VWx3eGNoc092Z2JvL1JMcWRtem1TSkpT?=
 =?utf-8?B?aEZQRXRlZWdSRmhuMDhLOGtzcDJCSENLNlFzQUVreDFvaE1rT3duOCt1VDd3?=
 =?utf-8?B?WlV1azljaHZDQ094dm1LRTdlMVRadHlUUy9MSGVDb1NrNkRJL1pXaEV2QjBO?=
 =?utf-8?B?STZOczkzOXJKanR0U3dNc1JOMlIyRExwdXZja2FYeUFoTlBST3MxN3hoNExC?=
 =?utf-8?B?amZqTUNEYktxV1Y4TlVZNmpjMFlZY28rUjE0V2tla3pvbnJ1ZngvVHVwMFlm?=
 =?utf-8?B?Y0U2VFZVVEVtNzE4K2FqT0ZNL0FudWNsb2lCSko4QjJTS2J1cndqZkJpVmNO?=
 =?utf-8?B?UnhJWXdlNFcwZXVOVTNyMGhUcXF1R21XNlZyamprZG54SjY3QjdaZmhWZXZs?=
 =?utf-8?B?OERQVTdsVUNlSFUxbHZJYU1QYTM4Q3VvS25jandqa3VHeTl6bWNoSFgyNWlY?=
 =?utf-8?B?OFVaZ3g2Sm0zUG1oNFdZd1BwSDYvanQ4UkNzQitSbENsb09OR1FacDVtV2VY?=
 =?utf-8?B?SDZVL3h5bng0WmRTejN2SDNLYm1VWGtkVS9RZVUyTG15RlpWdVgzVDFoVDFx?=
 =?utf-8?B?VjU3aXhSSWQ5c2hKTTQ4SXdJNTdzeW9Xc0JPSEUvTDFLcmdkbEJCTUdiZzNB?=
 =?utf-8?B?WXI3bW5iQ0dGUWxWa0l5b24rWklPTVI4MjJkN3Mza1ByVXN4V05PTGZTdSt3?=
 =?utf-8?B?NHMvZUFzbVFmWlpNczFEaVNpd0ZnQmU5VHF0WVFjTGc1Z1IwZnVqWE0zc0dZ?=
 =?utf-8?B?eGJZMk1aYmczbjNYVFpiOXFKUFkzOXNmMFJQWWVZaEVNaldJMHZIclFBRzJJ?=
 =?utf-8?B?Z1hzekRlVE5TV3QyVVFjc3NJTnJmV2ZYVFVSRU1jK1gxbGJRS2UvNmxxcHZz?=
 =?utf-8?B?aGNXajcwNnJJeVRoVlRTZkJoMGxmL01FbEIzaG9jaDh2VW94VTMxemRFc3hZ?=
 =?utf-8?B?ZlcwcDhhSFk5UGFjdG5JbkMyMW12RU9RYnlqckNQRUlmSHdGN1B4NTExTTdn?=
 =?utf-8?B?SDJGZm1UUzRYTkR5ckM3VGI4emYrVVFHbGk2bURYcTNlNmR4N3lUWnhaQ3ha?=
 =?utf-8?B?dVB3R3hGc1NURGFkWGs1UG5aeEVXeHRacGtnY0t4MHZSV0h3ZXVNSEt3ZTlO?=
 =?utf-8?B?NFptUmQyOUFPZklFUFJJT3VTQ1MzSEFpK1pmSHpzUXFXbHQ1NTFTdUlsdHYw?=
 =?utf-8?B?V3VTSzFxSVNuNzJ6MFk4TkFyTkRXMnNlK2NlVEQ5eXRucFBhWlBhOVVmbURx?=
 =?utf-8?B?UEtOdUVEU2lhcmFQVUVnNHhzbWp1RnZoTUticUNycHVrR2ZTc0ZQSWZqSU0x?=
 =?utf-8?B?WHhQOVFIYXlqR2tWVm4wQWJkajVId21WaFpacGcxNkJxSlg1OG91d3IyY0xv?=
 =?utf-8?B?WVJZS09xQklsUWx4SEhwYW1Pck5WcGNzdGduSXhZVWgvbFNHLzYxVE5DUzhU?=
 =?utf-8?B?MTArL2VmVzVxRU51NHBta1JvU3ZneTBzZmJKcXFxWUVSRW0xdTEvSnBzOXVp?=
 =?utf-8?B?MjlTVWRneXJkSWtBU0dHTElta3c4UUZyL3ZYWmoxSVZmNUVxSE13UzJGemNy?=
 =?utf-8?Q?1YG+OkQ02MeQMYm8=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 273292c2-d7f7-4e3a-8341-08df5b8cbe3e
X-MS-Exchange-CrossTenant-AuthSource: AM4PR10MB9423.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:53:35.6676
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5jk+XZRUboZcJve494vJqVY2q2gnVFYjWDOnCkVCQ5jx4xnPrisyJGnSWYjlqsLuIJvt9TPkxiaPFNLVazMGeanuuZMneZyACoXxqIL1J8U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6723
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 15:53:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25426

Hi Dominique,

On 12/16/26 4:07 AM, Dominique Martinet wrote:

> I don't have time to check your cve check script right now but I asked a
> coworker to check for me and will get back to you (.. which might take
> until next year given my current schedule, but will get there..)
> 
Great! Looking forward to what you think. I will also be on vacation
until New Years when this week is over, so no pressure.

> until then I also had a backport of these patches in 6.12 so I just
> checked this patch frist.
> 
> We resolved the Makefile conflicts the same way, but a couple of
> remarks:
> - I'm not using yocto so I'm not too concerned but I'm not sure how much
> sense it makes to keep the patch there instead of in our -cip trees, I
> recall someone asked you to submit the patches to stable@v.k.o instead
> of cip and you said Greg didn't want them, maybe in that case we could
> reconsider having it in cip kernel (or ask Greg again in case he changes
> his mind.. :-))

I am sure he can be convinced if enough people complain. I dont think
there is any technical reasons why he would not consider it. My question
if it could be backported was part of another discussion, so maybe there
is still hope.

> - the patches don't contain the upstream commit hash, OAwhich would
> be necessary for stable/cip; I'm not sure if it is for this repo.
> It's not hard to add back from commit message, but something to be aware
> of.
> - we probably don't need it but I also had picked up 658325c9c507
> ("scripts/sbom: add documentation") at the start of the series,
> and you're missing c16ce856e422 ("scripts/sbom: catch ValueError from
> malformed shell quoting") that came in later and we probably want to
> take
> - doesn't really matter either but patch 15 (Makefile: sbom: ignore
> unsupported commands) indentation is incorrect (tabs should be converted
> to spaces)
> 
ACK to all of that. This series was not really supposed to be the starting
point for any backporting efforts, as it is quite easy actually. I just
wanted to create a good base for further discussion. This implementation
here is what my idea would look like in practice, and if we like it we can
go ahead and smooth all out all the rough edges. So please forgive my
dirty backport ;-)

IMO if we want to use the kernel SBOMs we should backport them not here but
directly in the kernel branches. But that decision lies with the
maintainers in the end.

> Christoph Steiger via cip-dev wrote on Tue, Dec 15, 2026 at 12:41:28PM +0100:
>> Patch 15 was necessary since the SBOM script currently does understand
>> the arch/x86/Makefile.postlink script:
>>
>> ```
>> Skipped parsing command /usr/bin/make -f ../arch/x86/Makefile.postlink
>> vmlinux because no matching parser was found
>> ```
>>
>> This is not problematic for SBOM generation, and the only error that
>> occurs. It fails the build though, so we simply ignore the error for
>> now.
> 
> Ah, the arch/x86/Makefile.postlink was removed in 6.15 (in e6a03a666995
> ("x86: Get rid of Makefile.postlink")) so this probably didn't raise any
> eyebrow..
> mips/ppc/riscv/s390 still have one though so the sbom script probably
> should be taught about it eventually, but I think it's fine to ignore
> for now. I had only tried it on aarch64 so didn't notice...
> 
I think the script even has "known unknown" commands somewhere hardcoded,
that should be easy enough to fix properly.

Thanks,
Christoph
