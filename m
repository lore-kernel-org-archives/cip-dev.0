Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30226.1796191550000794088
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 22:05:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=WXvFOO5k;
 spf=pass (domain: siemens.com, ip: 52.101.83.64, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxe4FziYEoYQXxV8WNQjGced7luCDmwV2hooiiSvE5wBkF1LTAM/H1oFoRkmjFakIigqSZj9EJ9Ae8qtXOAOvPOZJ/678XExeHdyrVIgLrreCPWpE8LEeWMPoxDqVXuauBJpYqhgHY+q8lbrNCyEuyjTUfSqgVuyCugsk3BEHonsIXQf+iO4E+kmDkYxZnFxicEJWCxGVqL6kGTglxi2wx7gmXXjQA3nzk3HKJIIkrT6YiXgnD9aH2k5cs+VUlXuziUaer4TNUfQ1lGDnTvvuZ/7lx05goHYJAxXJkTs8Xg02snBYGduQQfBl0KEYA1+6egiPbIZJJ9aK9iffH+agg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9Y4CRhx54pomeRU3QSMBvlbI8oyQTs3egpZ3gvu19Y=;
 b=cNMuZWvVlmq/4jjOFFbZPW/kHcn2cwodIexhiUxN+J5044RVxT5HkkBTlwMmjgDH4nKvXanSDk5UfRnHrDuSv5G/Xys+8006YOt+e8zkR5cX3ubrntHUdR0JMfc8oYg4iz0sAWnz4R94HLANt9zz0YH2J4X+OdVWJn5U5nYwys+iog14LbTWOT9Y22WwijHxFtnKgvCJa7wkhqG2lChrV0ziGCkguh8L0diL1njSL1fwVQjodEikhj+FkZEePy5musNM71fYcLLox9qo6NTXVwjzNNT4Yr6jVKDYSZzNuZ9SCKIVbQe6eCLLKDYfEhkNPhQvBTPrbpw6XnLY//UTZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U9Y4CRhx54pomeRU3QSMBvlbI8oyQTs3egpZ3gvu19Y=;
 b=WXvFOO5kX9KHm332pU4eCx3gb3d1sBLHekqjQosKaQahV0hKHZHwuccoMuvxH2mkic7YuNp2figutKQgeSn5Oc/mxymJDtwM0g09zq9SPnobFfiQOJ6EzgQ74md2IWXuB5YO+JHsixdP/9q42gw4yCb5PEwXb3toz25Zm/1Iq7AQcxI8WWSsTND3Eg5Z85bwwnTCbcV7o4pPYZdhYiwYkDhFK0bI5r9QlOWOOhRAd2aE0pawQ25lbXDZHUhM3ZiBJYemOq8c0JQEpo3tQ5JZgb3kRNezG5EY+adKPcbe3lTM78Qo7nxofuxgMk1AFbpa34Cl1zUITCknPKJiru8qKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by BESPR10MB992176.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Wed, 2 Dec 2026 06:05:43 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:05:43 +0000
Message-ID: <0c5fd52e-cb27-47e7-bf6b-3c491f91d174@siemens.com>
Date: Wed, 2 Dec 2026 07:05:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v2] swupdate-config: Switch default
 digest-provider to opensslCMS
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com,
 Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
References: <20261202041327.82378-1-badrikesh.prusty@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261202041327.82378-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0121.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::12) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|BESPR10MB992176:EE_
X-MS-PublicTrafficType: Email
client-request-id: 690c9438-b4ad-4be3-95ac-3206d66ce494
request-id: 3ffc237d-9e53-469e-2ede-08df503a4cc5
X-MS-Office365-Filtering-Correlation-Id: 3ffc237d-9e53-469e-2ede-08df503a4cc5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: fwMUsWkTPxa8bUkAL2g9hhU6rpzmwvH6OGQ0K4tyNY3Wk0anO/glEp0NObp8KuqnCAO4i85eJKh28HwA+R0SkKAGUZoOq7IFu2WdGQ/jOfEscB/NLDrRtfiTjDZ4W27L6QI5RKM/huIsE/is8yPNicIeoGYAn1kFB0ArkPrGLRAq7IF3jCTvGIncALCY1Dz541DNZ+er+ay+Yg60qzyRbcxkKVVuu5DirXe5gMrG/cm1MIhhHIzHCYOvlfvOvv3h2Ba2+C01WXLfniW14ta+vTFXxVSqoXujJq+TenVSMDIIMwpVj2eJ2+gldKrqIhRQ5gp8hsDRAf+/3jlngPlN/ghm3qd9su8Oc0njhQiLWdM7oHeTzHdO4cHeRcF2lUUEnpme2Y3Rk5v+BFqQjWhuVCJ5CXL5Uaau4z/155es5yyvzmczTAn6fFAFy+0hhtQBpk7ugJ5nuzHcPM0OwAMcvaizcRtbkqW2v+K+9D1eaAUhuvuMBv4LXz+RWHGZOf4uhlzSLm4I8YCcbGSIPWBv3E2zDrkkQ73I13VWDdGlFXNNJTZBfC0BuHxJ0CYJY9EhUPejOKY29V6GPuidRXFjvsfn3HmKQ74DXPFCssXxH4OLW8XBjMHR39mfBnQ6lqvd
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWcxUW9kRWJtM0ZLK1RKcGhzV2gvSTJ1eHNhYWVaSVhOY0Zjd1JHSHNsWGJZ?=
 =?utf-8?B?RU5xR1hic2hTalZZeVVsVi8xR3BOQTQxaXZGMzBjT2srS2Nud0ZBdVFYQUFl?=
 =?utf-8?B?QWFHTWtPcUZnOHNtaUFES1l5RVdsNWJWUVJaaFNUdStNOXpTWE5la2EvVSsv?=
 =?utf-8?B?M21qdUVNRFRwZ0dHcHZZMmZMN0NVY1kwemRQQWlJVkxGYjNGYXpTc2QyNU5r?=
 =?utf-8?B?cnRiRXdhRFBLQXFxdHI2MEM4U3Z3bDJyNDl1NlNZOTBqVXFuRVpEV015MUxH?=
 =?utf-8?B?dERGVnVnM29KMzhnVm9wUEJVMktUcE15K0xqTTFURUdOVGV3ZXgyLzMydnZq?=
 =?utf-8?B?WGVMcTNEaE45MlVicEh2MUU2ckRLeVNBcDFDV2NlaTNKbzg1S0tVamhCWVB0?=
 =?utf-8?B?SHBqSTdtSXBVQlU4TTJrV1NBcFhCWmRnT2hPNG1rSmtUM3lFQ3F6UlFtd0l2?=
 =?utf-8?B?d0E3aHUrRFhJRUtmTnNKZUFON0tqbXRXcEdxSTNMS1Zld2VOcUZubWFOMk5u?=
 =?utf-8?B?Z1d2ZGVVcUNBNThOY0dqekhTcFBtV01jNWZiTTlPNjl1WUZ0ZUNYYWRvK25v?=
 =?utf-8?B?Ty9hVVg5b0xiOExrZ2ZkWnRwR0kwVmhEeURIT0FBbWlBN2JRYlRSYjd0eExj?=
 =?utf-8?B?bEtDTzNmRkhIQVBXVEszcnhhNW9zZkoySG9LUTJpSldoTjk1ZnUwaTg0dlFN?=
 =?utf-8?B?VlV1d0xMUElDY3p4Zm8rS05XVlBWVDdWL2hiQUgxYzlLSW9uNjF6MmJmdkQy?=
 =?utf-8?B?ekRKK2pUVDg4L1A0Sm5PRTBFRnIvNGR2YTJpR2h5ZGtmOHBLNGFkSFZSakJa?=
 =?utf-8?B?Z1IvRk1xM3BiVjd4eHZrQnN4UkpkR3QxR2QzY3BHV2t5cW0za0I3Uml0TU1R?=
 =?utf-8?B?a2tZOXk3NVdDT0dyTHhWREhWcGZZaG9oWThzRWJjbkVBL2NOZk5KSkZjSlN4?=
 =?utf-8?B?Z2dqc3NCYjYrNm5TQ1JpcnI2RG9Vd0s4V3ZiSUxyalRtR1AvU3hJUnBxZk9G?=
 =?utf-8?B?YnIrNjdraE9hTGVCN2dSRW0yY1BjSWRxTVdMdFpBTkdMcllUV0ZKS1ZNMzJt?=
 =?utf-8?B?RUJ3UjlEMExNVTdNQytINjJlbTBWakRCcUFkOFhwRC9KVEtSVFFNUTg3SWV6?=
 =?utf-8?B?dWt2ZkdrZUcwWGJ5b1YxSXhIWmk5R0RyNU5OY20zS2RvQ0tyTXd1WnFLMXVq?=
 =?utf-8?B?MUpidkh0b1lBZ2pkOGpFeFE1VUd0RytVOEt6YTErK3BUR0tPSDZXcGpDWFJI?=
 =?utf-8?B?cjVmQnJVdVkzVS9kM3RtNUFTU1U4U0dOa2J3Zk10VTg4cWpIYXBXVk1KWFJQ?=
 =?utf-8?B?SVp5VzNrTmFmZStvSG53UmxaYWdjTTlRdGJVUm9uemRqeng4WkZhNkVFckRu?=
 =?utf-8?B?S1ZtY0I0VEhNdGgvRzNTbGlRUnB5eUVMSWxVc0ROV0Q0VGJxYUJxejFBdUVW?=
 =?utf-8?B?c2tETXFWT3BWNmlxUmxTa3gvaU9SSEpITUloVFg2YUFBdVdHMldQZnVlUXBR?=
 =?utf-8?B?dzB2SDR4MitwMWQxKzl3Sk1OM1ZlQjNRYkNmd3ZXU1ZPZ3BlZ2QwSmsrRWMx?=
 =?utf-8?B?b1RIRHUvTjRlYWpxWnhpWlpCMFN6OWZmREowRkRHTy85YmVTTy9aVEg1aEN5?=
 =?utf-8?B?RXN6ZUlFNUlyL3ZkeHFIc1k2cVpwajdicndJWGh2RmNtSUt0VDdwd3h4L3g3?=
 =?utf-8?B?YXpMOUlhSWs3QXNVUmMzU2VyeU8rbmdiOVZNSDd2M3QvcXVVOHk2bXNtdFlU?=
 =?utf-8?B?bmRsd2Z1MkFJMFN3d2xMSS9PcE94MUcyUHJBeTRHY2RnMEE2dThoUVovNkZh?=
 =?utf-8?B?UmRLUDdLVE9kRHZVQWVXakUwZzZwY2lpc0lNdjBlK0RtZytuZVJBM1E5aFk3?=
 =?utf-8?B?VklrMWJ3cjhPMFZuWkxYZ2tyenRrZGR6bDdoOTBZQi9HSXhYd3lMZC9OMDBy?=
 =?utf-8?B?SmZvSTdZZUorOTZwbkloTlVEUzZEZWNOOUkzWHlBZEVYclBmcFZ4Mlp3LzJH?=
 =?utf-8?B?aU9aMGJINVZTWWUwT3dUUXhWdHR3RUZ3OWFUTGJPWm1JQmVmNXpteG5LYjhl?=
 =?utf-8?B?ajUvaThHeFpSTDUxbEt6RWZYaFgwOWJNemlURzl0enlISjI0UVlIRnl1MUFz?=
 =?utf-8?B?N0h2SFB4ZVVzY3Q1ek9yZXhnNTcvTzkrMEVHL0pTTFEvWGxyV1J1Sy9iOW92?=
 =?utf-8?B?Q0FLaUY1OVlTQkRhVFBOVTVOc2dKbmliRmtRdUR3cnIzR0lFVFdpRkx0YWx0?=
 =?utf-8?B?TXJVT0s4amZvemtIYkw4NWV0NThWd09vREJvNFRxTlRiL3dHUEFCZDFMZjVw?=
 =?utf-8?B?eGV0dU5NOWppaXQ0THUwUVlhd0t5dWhvSVI1ckx6QlRyc0ZzdmU5Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ffc237d-9e53-469e-2ede-08df503a4cc5
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:05:43.7065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Iv6TxsiZAhj783+e8h80W8c8cLB8RReTzQDjRdWAU1SL09KnFGWut80oX9hBPDZu1gAhpJayZkxlFoArrHIlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992176
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 06:05:57 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25276

On 02.12.26 05:13, Badrikesh Prusty wrote:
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
>  .../{swupdate-config_0.2.bb => swupdate-config_0.3.bb}          | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>  rename recipes-core/swupdate-config/{swupdate-config_0.2.bb => swupdate-config_0.3.bb} (93%)
> 
> diff --git a/recipes-core/swupdate-config/swupdate-config_0.2.bb b/recipes-core/swupdate-config/swupdate-config_0.3.bb
> similarity index 93%
> rename from recipes-core/swupdate-config/swupdate-config_0.2.bb
> rename to recipes-core/swupdate-config/swupdate-config_0.3.bb
> index 99e7a16..23b71a1 100644
> --- a/recipes-core/swupdate-config/swupdate-config_0.2.bb
> +++ b/recipes-core/swupdate-config/swupdate-config_0.3.bb
> @@ -22,7 +22,7 @@ PN .= "-${MACHINE}"
>  SRC_URI = "file://swupdate.cfg.tmpl \
>             file://hwrevision.tmpl"
>  
> -SWUPDATE_DIGEST_PROVIDER = "digest-provider = "pkcs#7mbedtls";"
> +SWUPDATE_DIGEST_PROVIDER = "digest-provider = "opensslCMS";"
>  SWUPDATE_DIGEST_PROVIDER:trixie = ""
>  SWUPDATE_DIGEST_PROVIDER:bookworm = ""
>  SWUPDATE_DIGEST_PROVIDER:bullseye = ""

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
