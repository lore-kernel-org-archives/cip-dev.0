Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.0])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30091.1796189107701260508
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 21:25:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=MOsGDQ+0;
 spf=pass (domain: siemens.com, ip: 52.101.66.0, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TbrWLCldHYvjSzxBOMrSC3k6jL8JuTaEBLZ0LSt6AZDiJXt4GBSBFXhGrcFZpaLBk9bSrlH3ScBL9zkrRlwsvn2EUivg7RUMp0x5i5SOGdL02tGsBtuS7ow4RiI7myvZ4DLpa2KnTMjtmppfben7Mr+fpLwILBZu1CCnnl+uXj1I85Q4FdgDovJKgUe+atpj8OcHUzQeF5I2WvI+BWDpJE8iTeI2503kDnMutiR5ZXc7YHBhIWe+wVc1xIW3S1zW4i4QDfPUV3V+PrWKMPl342ivcb5X51Bzt4WuV/a69KaqId3TbacLPE/ZqRjUu9iGXUaHfHsfBErV1qhJI/cWiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t3bxXyOmwPtWZDipSPa4vHab33BvkFqHA4AeQDhnDUg=;
 b=HMHgAnD16ryzitRBXL1lSuYnJivK7T++uuHKF03eJUdTk+wWAnBWp3BUuTzkN1C7f6GIgQFTFI9XotpaGhnnQePqO/05zH7X13xPMU1m3ZhbpGEov6XMxwaU17AwdUtx/XZHOR9ZDRoNH0cJ9ZdTANaV/o0fzW3S5rRvNDBOQ2OqzsQl4JZrg5uBFso+Qq/qkTnKxwGtgjs3o7XWWPQVA/PsWhXI6EqT+3nkLO+CkDqung2PtnbNoasAW1OVLO+XPF2HEURFk8OtuQ9U6rwHQvHJyqjOCd3G2U+JBGXWKqZkoccBJ1sOMUngTMypP42Y8RpOAa0mQNIVqmpDsybErQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t3bxXyOmwPtWZDipSPa4vHab33BvkFqHA4AeQDhnDUg=;
 b=MOsGDQ+03tN9AjwX47zdogSI0yM8V1S5T6iyJprVWjYzvjUjP0J5Wp1XjGwx/YO+6jzT9QZgyAacz9x1YbLnrxU0frLtwcr8nBy0E5jQx8rfKInJbcz68AB+MBUVVAfiEtnYJR4S0qo5CM8AMV8MSQI25wYO2MWvzRSfcFWuXQbWR/zniGrVkGihWGw+dIi6CtSvyKGt8nWSai7dikr6z9EwOlLZPgRsyLZc8UZhkVe39UIpHGSwNckJII0KMN2xya7dFPAY9nwaaeR0IFBqEK6j9F+GhLsvg7YTNkxGTnTiq6a7O2Jzh2g/tsRyvvD1f9napwpnsf+bM8nZ8jsNeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV1PR10MB5987.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 2 Dec 2026 05:25:02 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:25:02 +0000
Message-ID: <7c904c94-a625-44fe-9a53-7761e06338ad@siemens.com>
Date: Wed, 2 Dec 2026 06:25:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH] swupdate-config: Switch default
 digest-provider to opensslCMS
From: Jan Kiszka <jan.kiszka@siemens.com>
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org,
 Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261201194500.76232-1-badrikesh.prusty@siemens.com>
 <c088cdfa-5d2a-49d1-a773-d45227ddf41b@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <c088cdfa-5d2a-49d1-a773-d45227ddf41b@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0224.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV1PR10MB5987:EE_
X-MS-PublicTrafficType: Email
client-request-id: ec139a57-9506-4279-8d6b-49304360f52e
request-id: bd38de31-0e7c-445c-3455-08df50349dda
X-MS-Office365-Filtering-Correlation-Id: bd38de31-0e7c-445c-3455-08df50349dda
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|55112099003|56012099006|261028144727099003|261021123027099003|261021121427099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 15Oy89Ex/YRutlkl7iS2tMaq2CYQsji1isq3FXhT8jWcbCnzJ1sG3RKS99mx0USop4s1foc2C6f84n2g5kh39NhNA2BPBw0xZqQfbmy5gKNdaa7fsrNhMmpU/VnLhhqKDY2jdC574twnqi5X1MHM/VGtqptimQP2DF1lsKUjcWQ3+EEu23aQk0D6Licxi7ry1jy89AAQGG0Xd5G6TNh3VdD6LhRODaIfnUUOUS9xFZvd6tVTyUHQ/NTiE59lnmkAZ9sTwLPTguyzMNOpzYYSKBlyXFFVYYQyAD/h40XgF6eF/IBGsKOTW4cE0N6lbuwdALSQJvESmzh8zDrLzoQXA7y1Aa8Cb/Y50Jtu3Mdhn2hB1ZRj+7W1m4/ix+UsEyOk++e5nVVDEJRIe+RQPH/39JjBXCCpBmRglq+YdSwkDV5KvYB00j08DlaiIzekXUMi/uWD0i2URKXOgPEhgrWqwVgc09TRfI0dN4ocHZY3eQapPLzfbH4qjJd874mrJH1wzvnPosV3JrynzAngTB7hCyIabrgUY6y7QoLe72FOtUONE83agH6aVMA7hy0wJhjowdyxs7uJ0eCEJKThz3uGRoQzSEKPMCk+84XWH3QuW8VdLvgQMgWBJmj1E2tix3Bb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(55112099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NjJDSUtYZ3VBblF3Y1dPUE1KajdXR2Y2THBsYUlJcXJFakxGbEgyOUJyR2hs?=
 =?utf-8?B?dGVhd1JoeTc2TS9rZUVkWFlycTNqQlFZOC9jOGQyRXZMQUxXWnpFc2pOUyt5?=
 =?utf-8?B?YVo3akpGc21wQ2JvTUVqcDlQRDlsUER0cEt1ZmcyMUdRbnBraGFVWWtEWHNp?=
 =?utf-8?B?R2FqdldoZjV2TW9sV2VBcnZKN0xtTmVLVU0yUDlNL3NmajZqRUVtTngrbmhI?=
 =?utf-8?B?UHV2eUFlWmZLaVBZVHlUMTB4THh4NGlRZDRrZGRzSHF6WVA0ZUtsUGx5MHlV?=
 =?utf-8?B?UVZNalA1eXdMUVllRjNhZWtPRTdnMTA2RitXVmgxN1FLRnZXVjBQQmRsRVlO?=
 =?utf-8?B?OGRjVm9NYVRzalVrRngvbjRrVVEzeGpSUFk3M0YrMEdwVjJ4MEsybDduRVFO?=
 =?utf-8?B?b3EyYXlMUFZKeURXNkp1ZnJFaVMxLzZxb3JLQldRK3FYM3JOOGhEcHE4V0Fo?=
 =?utf-8?B?Y2NIVFJiUkJwOWU4Z3c0cG0wTlpKWWFZTW1oMXhmbEFnRkJDWFA0M3BpTlB2?=
 =?utf-8?B?NHlyUTVicmdsNU5LODJOb2xBdHFOaEMxQWRUZVRIdzVMQWNCc0x6KzZCTTF0?=
 =?utf-8?B?V3d3b294Z1BVdzFsSjR1Q2JDLzFIYUJGN2xDL0RZQWxYN3hESlBzNmh3bUNZ?=
 =?utf-8?B?L1hBZ0U2c0hlaWRKMmJQMkpScFJGcGJlK3BscER3Mkh3OXJWQ2hEL2hPeHRG?=
 =?utf-8?B?RWoyNkUrUC9MMXZLTlRBdjljN2hFZEkzeTR4Wm9nbHNXOE1naHEzaVlCV1lr?=
 =?utf-8?B?T0xiakxpRm82STEwbmorcmFlYnJDNEpPeEhWLzZlTnRydENNMTVZS2N4N2tM?=
 =?utf-8?B?ZGRzTUxoS25idmFpTUd4NjFhVFROaUdzSzlYZ0NGcDVkME50a0JEeEpEaldN?=
 =?utf-8?B?WVJPaXdTeUVUN2U4M2dCV2hVTE1jaktYZVBMVGUyYUdIVVlISkk3V2tDRWdy?=
 =?utf-8?B?MHY0TDBuQlp3OTc5UUFGMVNLamlMSmNwNGpDMCtQOXdEQzRmblhHTDBENjB2?=
 =?utf-8?B?WTVnb2xBclllTUlTWU1FR0FpUzUzTjdQK3dTNlFhWWtTcFc1Z1dHcCtMT0Vi?=
 =?utf-8?B?bTBnZzVQNDdMM0Jhazd4Q1UvM0NvSnV5cU5TWS9rdndGNHM0YjB3QkpMT2Fy?=
 =?utf-8?B?SlJGUG1mejRaR0pCY1lBbk0zNkQxa2xRMmdRSjFwTTVTRVZKMnNuTWlHdkNR?=
 =?utf-8?B?bzZGb0VQTTdvWTg3QmRIajZOY2JnM1ZHbS9wNXNGSkpCRVAyNFg5RzVrazE1?=
 =?utf-8?B?ajlySElweWdoYjZjM2l5Y000YUs4dWZHRWxNYllRYmkwNzF3SThpSXBVeXl1?=
 =?utf-8?B?MjdrMnIwZWJxRlNoS3lXbXJJU1N3LzhZNllCbkp4VDE1S3Fnak1QZVdSQUZZ?=
 =?utf-8?B?NUNKQmJNU1kvS2JtWTZDN0luMmNFR2lKQ3laTWJoWDgrMmdHOHJad1ZncGxT?=
 =?utf-8?B?cGlJVll2Y3NDSGQ5WjdiazQ3T2RQR3hmdDJwSDQ0VXpZcnZYbXJtVCt5QVhp?=
 =?utf-8?B?bnRlRUgvMlRjOXgvUWRNUVVrV3ViLzQ3cUM0VDhVNUQwZnA0K1BWVGtQNW5Z?=
 =?utf-8?B?R0xnaHhHMkNYbnltazZMRXRMTnB0SnQvTEp5R093SDg2TnZXTEM4UzQ1Q2tM?=
 =?utf-8?B?cUZSSUxIVkIwVC9tWk40T1lHaHkvMVI0MHNlR3lWdS9YcWU1TGVxT1VNQUVY?=
 =?utf-8?B?Q3hTSGY1RXRZTTdYVlorNHZ3U2dWY1IrYVAvMm5RZW1rK3lWTnE0dnY1ZmFr?=
 =?utf-8?B?UGc5TU5tcCtMQlRrV1l0eTExMjU3K1hOYkxUNDhXSzY2N0V5UU1LY1ovR2Vz?=
 =?utf-8?B?TkpqajBjcTBQMG93M0M4ZHB4MEY0aHB3cWJiZk9RdzR2SWlSVEVVbkpLOWNn?=
 =?utf-8?B?b2luTjQzMDdQTzVyOUV2N25oWTZDYXdDemVDakVtOTNJL1p1aUNUT1Jza20v?=
 =?utf-8?B?RlN0Yk54Z2hNdHV4VU9KbW1kVmgra0cwSzFzcDN6YklVL0pNS2JsSytqZkZt?=
 =?utf-8?B?aWZUbHdJN2xpMFlFUGZFek10a0lFUEJ3T3RXd3UwTDI5RDNaWnk3bDE5bWJE?=
 =?utf-8?B?Qk5mVFlCMDU0c1I5K002bXpudHFkY2xZZ3BHOEtDeGpzYVM4akxxaU9WbjU3?=
 =?utf-8?B?WVNFcGdkWHNLNzhsMWZEamxsbjNZUkkyMTNTQlJ2RUpZRDJMaFdyZW9RUHFv?=
 =?utf-8?B?bVNHQXkxNkNXNGU5THJ4N0J5cUxROUFsUjJZVW9ZcVo3NU04bDJiRUxzbW10?=
 =?utf-8?B?dTBHTHJ6Q2x5SDJpOVZPSWl0MDVoY0pMWXlMVEJ1R2tOY1FRWkh4Z0pKSGxB?=
 =?utf-8?B?QXA5cGU1dlplTGJLdGtwWWpvUTRVZkZ5ZFRmVHpzcENocGo1VG5hdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd38de31-0e7c-445c-3455-08df50349dda
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:25:02.7620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EdH9Th2193VPdIeJcfcwdg9NnjzhYlh2T4sj7x2BX5NJd9LWDpKacGSV+nw+ac4iyjIddGiRaqIwpDznlOUVCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB5987
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 05:25:17 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25274

[resent with Shivanand's new email address]

On 01.12.26 21:04, Jan Kiszka wrote:
> On 01.12.26 20:45, Badrikesh Prusty wrote:
>> Commit d0bfc9a3 introduced the 'digest-provider' configuration for
>> SWUpdate >= v2025.12 (targeting forky/sid) with a default value of
>> 'pkcs#7mbedtls'. At the time, Debian's swupdate packaging built with
>> both OpenSSL and mbedTLS support enabled.
>>
>> However, Debian unstable/forky dropped mbedTLS support in commit
>> 45675c48d8e6 ("Drop mbedtls providers") [1], removing libmbedtls-dev
>> and CONFIG_SSL_IMPL_MBEDTLS=y from the package. Consequently, the
>> Debian binary now only provides OpenSSL crypto engines (opensslRSA,
>> opensslRSAPSS, opensslCMS) and GPG.
>>
>> Because 'pkcs#7mbedtls' is no longer registered, SWUpdate fails on boot:
>>     [ERROR] : SWUPDATE failed [0] ERROR swupdate.c : main : 1016 : Verification provider pkcs#7mbedtls cannot be set
>>     swupdate.service: Main process exited, code=killed, status=11/SEGV
>>
>> Leaving the variable empty causes SWUpdate to fall back to 'opensslRSA*',
>> which cannot parse the X.509 certificate used by isar-cip-core:
>>     [ERROR] : unable to load key filename .../swupdate-sign.crt
>>
>> Switch the default SWUPDATE_DIGEST_PROVIDER to 'opensslCMS' to match
>> Debian's OpenSSL-only build and restore certificate verification.
>>
>> [1] https://salsa.debian.org/debian/swupdate/-/commit/45675c48
>>
>> Fixes: d0bfc9a3 ("swupdate.cfg.tmpl: Add digest-provider option for signature verification")
>> Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
>> ---
>>  recipes-core/swupdate-config/swupdate-config_0.2.bb | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/recipes-core/swupdate-config/swupdate-config_0.2.bb b/recipes-core/swupdate-config/swupdate-config_0.2.bb
>> index 99e7a16..23b71a1 100644
>> --- a/recipes-core/swupdate-config/swupdate-config_0.2.bb
>> +++ b/recipes-core/swupdate-config/swupdate-config_0.2.bb
> 
> Please bump to 0.3
> 
>> @@ -22,7 +22,7 @@ PN .= "-${MACHINE}"
>>  SRC_URI = "file://swupdate.cfg.tmpl \
>>             file://hwrevision.tmpl"
>>  
>> -SWUPDATE_DIGEST_PROVIDER = "digest-provider = "pkcs#7mbedtls";"
>> +SWUPDATE_DIGEST_PROVIDER = "digest-provider = "opensslCMS";"
>>  SWUPDATE_DIGEST_PROVIDER:trixie = ""
>>  SWUPDATE_DIGEST_PROVIDER:bookworm = ""
>>  SWUPDATE_DIGEST_PROVIDER:bullseye = ""
> 
> Shivanand, was there a functional reason to pick mbedTLS back then, or
> just the need to define one when there are more options?
> 
> Jan
> 
