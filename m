Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20579.1796155446316992244
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 12:04:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=mrM+CXLs;
 spf=pass (domain: siemens.com, ip: 40.107.162.24, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OVFGVH8CRxlm7dvvfDFLDlUZtPSc3Ky+YZUxxdiPrsCazSml7/Jc86gBodkPILCUQOMjGUOq/mLukyED8LcUDFOGBa+2W76TzgSHtb/GdCOy65mgIeRhMHKCv5+1sn+xUxkiTZKd0aHr1yPDT+qEOHu8ZLCuCXLdLaJNVzzCqZTBecMaed9Hc0T1CllFt5eeZn5c4A9uPNbboZm44A8jGULQ0dQ1hFZeu/T3euhY3p39cMbZvQCsZcaHt8spGjOlxVbZ/ewWTTV5vz8z2kRaizryH85kjNcWwL47I/DcEm6y4c0aG5Xx1HMqNDidFjMinE7LBAf4ov6ACc3ldKzbbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yl5t5IDRRyLdFwm7g0VuhJvQOffUBGqMYr600eGzn4k=;
 b=bUVpdP9ZTzB9FdZL8znIlcWghhRetbXVQ2dExxc335fgBiNQL48+RUxbuiw05r5iygdOsUybB1B0jAbfwvt8FkwTkTqy68UfI9DFeCJqvL8ZaApI1VidI52+oJEGTQXsMBmWKNiaPxl5FueRvZu0QepVCAnC6s+GEGuPhq+W9GkwmgXJZbO+s2hmrl01lQcqhyiNJ6SgizFcDPybXhhLmy52ex8djL01m6M7niK6d3mt8lJDDI9vSTj17UurVXcSrwcGsSi5kgIhxK94brUSByjdqbXoP58JyaqNogebb+Ww1LnPmZq2qM5KZfSsvEYfBuk7PcLdW9NOz8SVxTA++A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yl5t5IDRRyLdFwm7g0VuhJvQOffUBGqMYr600eGzn4k=;
 b=mrM+CXLscaNtQtARtIVNEVZDQ8GMCeuwyjLoggW4o2i4YRLey/iAyqbgGUDgmfl5NMxXA4ilsP1+QsZyrHu7A4xI6SEWcezICp017H7gXMhpJNB2xVVG4/2oasARMZ0TIfFGQXGLEqICZKhLYjnENnI/tqvpvKje0aPw77dfsmTThAU63viCZK/LsYaahdpKpO0pFqDYRq9E8DPhx84NpPQvK6lQiVxOq47kB+IKDsJssKWEYbLoDAxzX+ksK2SJyXJO9r3Wlc1pGUo8kJBUbtaxxqPrmIQ/HRU7453kBRmdfofqpdbUa81zoqF0nZKx0xF2Mjo3EG8UpwfDs5htbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7975.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 1 Dec 2026 20:04:02 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:04:02 +0000
Message-ID: <c088cdfa-5d2a-49d1-a773-d45227ddf41b@siemens.com>
Date: Tue, 1 Dec 2026 21:04:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH] swupdate-config: Switch default
 digest-provider to opensslCMS
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org, Shivanand.Kunijadar@toshiba-tsip.com
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261201194500.76232-1-badrikesh.prusty@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201194500.76232-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0333.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::8) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB7975:EE_
X-MS-PublicTrafficType: Email
client-request-id: 317fe13e-4d70-4ab0-a3e8-b1eb7e75ed75
request-id: 49b81796-9f34-4227-3fdb-08df4fe63e79
X-MS-Office365-Filtering-Correlation-Id: 49b81796-9f34-4227-3fdb-08df4fe63e79
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|55112099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: Ac18FLACLEw6lNdB0QEfFVgsKhZh7rvNjCI5lJwAo27Zw19xnIQ6Otq9EayC/l3kl82xgCDHBmHQeNiuYczdEIZ9FruY2W20SY5xQj4YimckzMdTL+AcTmRvXmlGOG/yMmlsGNgONuUKfPlh1fu3G7eZ6GklEgWiyUZCzjIZrmgGMZec4ABkySkEw8Lll88mnklB8FP3tUba0iqh0TvZQuwx3euN73E9TydLf34+4lmosKRK+G84b+qT93JDV+1K+qwG9q3ycgCmHKHQSpjG6hZo7uB1OvXhQKAp4wsVx9f5mOV0Hwv7cPRJQcwojNYlwqZVTtYv7CBqyCeeQd9ts4/Drn/+XeKnkPyxlXyKoI0+YsMB6B0/w1hO9FloSaHz5alOd8ltiLBVAfwdPDDiMPB6tJRpeKmRtNHo4+YKLKceUvdFLDeM5YjK9ezkVfAYgX2Eqa0sP5vVxZ9v+LLAeMtDFenPDvtx5O46c33/TpeD8hTnfE9D0yLH8440v5k4HCFHAma/qG8MnqZqw8fQduEcNmA+zHxQ2oDcncMsz5D0efLclmVDQcM3Q3e+N7lyn+VgvCq5kNNzKTmm/vEA4YUuEBTsvVRGp0QNVnaEyFGzrypIRhJ8/BsUlh4fWPGt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(55112099003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXBvVFVkLzBTVUZzUFE4Q0NzQUpObFVYNVBFUE55YTRCZE5ld3hqMkNnOERy?=
 =?utf-8?B?Sy83QWE3RlRrQUhZRzZTdWFIY0xGVUI4K3drU3hoV0hReWpUeVZmVVFrb3Zo?=
 =?utf-8?B?Z0ZHREhEYjdvNlNNT0VNVWMyY21ZdGl3Qmt5SU5KUk80c3A0QUpWQnY0T2RQ?=
 =?utf-8?B?OG1QL0JrOTVCcmlKcjdRMktxWFppU2xJU2ZHSHViR2Vva2g0Z2NLOVhWaDdp?=
 =?utf-8?B?cHY5c05nRTBzMStCZmJYaDkxQ2lVZWRtcGVKU21OUzA4akxmWXlvcCtJcjB2?=
 =?utf-8?B?MHhrU2dOVlp1c3o5T0dFeHNWWjFRNDZrRWRidGVncCtJTmEvOS95NkRPNTR1?=
 =?utf-8?B?KzIycnF5L05hakZTMDBscDM1MGh6OFcwbDlVR1R5SEZZWWhrSEZiYmtjSnJC?=
 =?utf-8?B?NWl4UVRDZys2VmdaRyswMGN3MEh2S0x1V01FdHIzckx5T0dZL3UrVHl5VmtL?=
 =?utf-8?B?dzFHSzZaYnFoV1JhS01uMkNCTGxPeE4yU05wYkxxcmlWNThYRUtPNG5SM1Vq?=
 =?utf-8?B?NmlwaVByWEd0bTJ6VE54Z3c5aFNKMUt1TG9VZ0FvVS92V29Kbll2WG5OVDk3?=
 =?utf-8?B?TlF1NVMvZTNiRzJ0ZDRZd3JTQjFKb0lxYXJacmJOVnRKU2dwME1vNHcvdDIr?=
 =?utf-8?B?SGhQMTFva1lta3IydjluQ0xIQk5NN2I5UEl0azBuZklaVkV6NjFTeUdkaFhI?=
 =?utf-8?B?REdGdEhzdlA0ZzVSVGQ5cDFwNk1CcjFDa3lHNk5rNnBueTRwenlHZ0d3TXIv?=
 =?utf-8?B?SWZRdUl4TDEyTm1MektxNUpSRlgxbWVHWUp0eHQ4dU5LWEpZZ0lvTmNZSXRW?=
 =?utf-8?B?NTE4T0lCRDJaMlJBMUVvcmh1R3UvMnBzTFRMYk0vT3laS2tJYjVQZnBkcWRh?=
 =?utf-8?B?aFJ4WDliL2RtbXVFZ1lubU1wQ0ErOU1aRG5rQ250VHo5NGRXekJsVllmbmlx?=
 =?utf-8?B?YlpCK2lFOFI2ZFkwbVFmdHlVWTgyNkFGcTRuNkt3SnA2a3pPTGhDZEJFVmg0?=
 =?utf-8?B?bmp6QTUrMjNJd2dQZ2NrMHFDNVdoci9QaDR3Y0JHL3l5Z2NwWlZpMHhwU3N0?=
 =?utf-8?B?aC9zSC9YNXVjWGJpVDY0TlZyclB6MjhFMVV6cFhmTVoxMThuY3BiQ0l4NWMw?=
 =?utf-8?B?Y1VLUjlZdE0xUzUvMzJ4NGtCM0V3VW1kYi93QXRVNGJud0draEFpMHJuZ0sv?=
 =?utf-8?B?TDZIUVlVejE0TkwxYk9JZkpZbVBNamJ2YmZiZ2x2NDJQZ3d6RDU1ZThsb2Jz?=
 =?utf-8?B?SlRySWdXaFRKeUhRYlh5T282OWxGaDN6VmVNTndtRjVTanZuWXNXajlpUHBl?=
 =?utf-8?B?TWFoZWQraVZUN2RRVUppSnBNUWFiQzhDR2phSUNBZVU5YXVpVW5OTUZJQkNn?=
 =?utf-8?B?REx3RDN4VDRnKzgzd1ZjTjNwRURFYkljWkt4UXNWbWtzWStPRVdTK0NQTExT?=
 =?utf-8?B?UTNvVGduelZMb2I1YVdJaW54NHhIRmZQNjNiNW9JaWtQVy8wRStPNEMrdDJT?=
 =?utf-8?B?ZWtEZlJ1aVNFaWFNR3I3V0FvZTg1QW9veHF3ZktTdE5Yc3ZEdGRYcU9oN20r?=
 =?utf-8?B?MU53VUVnekp1Y1kvSzlQcHJDTVkwTEpPSmV6R2p3YTUzcXRXVFFQZmJxclFv?=
 =?utf-8?B?VFBGSXVkZnVlN0wvWjliLzlkVlhrQkx1QUFGdWFIRFh3dEtCam9lM1hBUGxL?=
 =?utf-8?B?Y3RqZVBTd1JwaWd1UFNVL0oyOFVBTXd4VVZRTlRKWDMvODJxVHk2UW1vOE02?=
 =?utf-8?B?SE5DS2dCRlZuaFZvTEdPR09vMHFaV2p4OEFVd2xLZE0wMUx3R0dpbXNIRVBH?=
 =?utf-8?B?UnNGMHpxRGgzcTliNEtFaUs2Zm1pd241RW9WclRrYnVxREp4SkU2L3pMKzd3?=
 =?utf-8?B?TEpremIwLy9QUmFxcTlWZThMTkxCZkt0TW1wUDR6b1hCUWRMSzFFRDRsdkI5?=
 =?utf-8?B?cVRJMzlDOWVMa0xwUnpKakx2VWZjZ1lvc205dDBHejdTSXdSOFdvc2hmUFdx?=
 =?utf-8?B?d0JmMExiL0ZYcUFmbU5vczdMYWZ5cTdMYjY5NnF1U0RWdmNtVTdYV3F1Y2VP?=
 =?utf-8?B?Y1dzRXlhWEx0SEhGZU5mOEV1Z1RvK1hiWkJUcGhGeUFDeXRXMFpYeVltQ3ZU?=
 =?utf-8?B?ZC9rV0gwZkZiUHAvR21KQjZGQU5HY2dMTUFVOWdGampQc0gvZmFFbDJrQ0JG?=
 =?utf-8?B?VXBaZGpsb0cwOSt1Z05mYnhCTFROeDRZMjY4WktNdWExZU5uSEVhRjJFYWY5?=
 =?utf-8?B?eU1HN2Z4K3VPcm9LMExLSHoweUppbGc3OUFncUNiUm42TW1DUHJ0ZVh4V1Zi?=
 =?utf-8?B?eS8vMWhjcVhrTE5JZUtFUTFZTlNSUnRZU0xjY3BzWHNQT0ZhQTRlQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49b81796-9f34-4227-3fdb-08df4fe63e79
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:04:01.9841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XM42UxEJyNUUP53dLqD3+HN76O36Rr1yitgXCAMvGshiyMnbN2TSzuC+EIUsGKfqWFJBsIRnex/ymRuKbkd9mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7975
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 20:04:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25268

On 01.12.26 20:45, Badrikesh Prusty wrote:
> Commit d0bfc9a3 introduced the 'digest-provider' configuration for
> SWUpdate >= v2025.12 (targeting forky/sid) with a default value of
> 'pkcs#7mbedtls'. At the time, Debian's swupdate packaging built with
> both OpenSSL and mbedTLS support enabled.
> 
> However, Debian unstable/forky dropped mbedTLS support in commit
> 45675c48d8e6 ("Drop mbedtls providers") [1], removing libmbedtls-dev
> and CONFIG_SSL_IMPL_MBEDTLS=y from the package. Consequently, the
> Debian binary now only provides OpenSSL crypto engines (opensslRSA,
> opensslRSAPSS, opensslCMS) and GPG.
> 
> Because 'pkcs#7mbedtls' is no longer registered, SWUpdate fails on boot:
>     [ERROR] : SWUPDATE failed [0] ERROR swupdate.c : main : 1016 : Verification provider pkcs#7mbedtls cannot be set
>     swupdate.service: Main process exited, code=killed, status=11/SEGV
> 
> Leaving the variable empty causes SWUpdate to fall back to 'opensslRSA*',
> which cannot parse the X.509 certificate used by isar-cip-core:
>     [ERROR] : unable to load key filename .../swupdate-sign.crt
> 
> Switch the default SWUPDATE_DIGEST_PROVIDER to 'opensslCMS' to match
> Debian's OpenSSL-only build and restore certificate verification.
> 
> [1] https://salsa.debian.org/debian/swupdate/-/commit/45675c48
> 
> Fixes: d0bfc9a3 ("swupdate.cfg.tmpl: Add digest-provider option for signature verification")
> Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
> ---
>  recipes-core/swupdate-config/swupdate-config_0.2.bb | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/recipes-core/swupdate-config/swupdate-config_0.2.bb b/recipes-core/swupdate-config/swupdate-config_0.2.bb
> index 99e7a16..23b71a1 100644
> --- a/recipes-core/swupdate-config/swupdate-config_0.2.bb
> +++ b/recipes-core/swupdate-config/swupdate-config_0.2.bb

Please bump to 0.3

> @@ -22,7 +22,7 @@ PN .= "-${MACHINE}"
>  SRC_URI = "file://swupdate.cfg.tmpl \
>             file://hwrevision.tmpl"
>  
> -SWUPDATE_DIGEST_PROVIDER = "digest-provider = "pkcs#7mbedtls";"
> +SWUPDATE_DIGEST_PROVIDER = "digest-provider = "opensslCMS";"
>  SWUPDATE_DIGEST_PROVIDER:trixie = ""
>  SWUPDATE_DIGEST_PROVIDER:bookworm = ""
>  SWUPDATE_DIGEST_PROVIDER:bullseye = ""

Shivanand, was there a functional reason to pick mbedTLS back then, or
just the need to define one when there are more options?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
