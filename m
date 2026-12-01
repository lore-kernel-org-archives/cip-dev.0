Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.63])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7123.1796115239705154923
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 00:54:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=GqC/x+kx;
 spf=pass (domain: siemens.com, ip: 52.101.72.63, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HShrTJhkOCQPH4MBVpkqc4Gpc58joNnCizvPzogDcC8OyPns2ocSwZ7azivCSBRSqiy/oN0tzhaWys1Sl76VUCsFQp7fha2r6/BwEkpsNmuy3g8NcHTvbdRVkDKsX/9dCGqDcxIKRfNKjexujgg03het0Fj/2AtVs4YH5Z7nulOK6DYjyI+BOwZdNPi/6PTG9XK1RIAjVGGWCpFQzTP7Njti7AiFlDq3G77FsYLZrjkhVuiQjE2dPGPF7J4TCG9LUPc45jyITJTSLDnw6IsdGlFoOCFmr/bhjvNGC510GQBJhk4pMhf2f3SpqDR+rhAjspTXrs+H7+YSb8LM7QcRBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fsv4jentxSeL/Kry3A/M+3bGevVRPG87B2dnFEeUPkI=;
 b=IAjVnIe3cC0zgbVab21vHTlCGMmN8I+32kllmAc9VjbJXrV7BSctLvNrwBPDq8QN+3wpFHMvFFmt7RZa6zQhUiS7NzeiaG32wiKPSxQ2CDj6Bw5NL4/t3Gof+4FQfgP5A/0l7Y9y2RmYEATZOd5OUgR7HVL7h4WyN0c5OPUH+RFCELR/pwKRzuTyWO4ChjK7rx6IPwaArBuRWup/XS2YBaVfIUH5ekzZNcLVHvTqxT+fDJ9sXUGwrbAR7jEWiDYlXe8j1mC5zv4Qf91tHcCwDrUHujSAu3n/Q+9SxX/a/e3YiYsa0r6YpcRIRdv9dWc3qzphUQIwRYMIEoKzAVx5wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fsv4jentxSeL/Kry3A/M+3bGevVRPG87B2dnFEeUPkI=;
 b=GqC/x+kxGY1DtOmjqJHsyKbBTsKzZJYISdikQuRPL9q4R7OWq84Rvv4M6djGSoAtq5q8tHve5tlZ80z3IhIpKfuyFudouFtaqNX5OdH2J6J70w7WTAANFCnSeRJTjN/MDikhh1gvptCGDb3zsMhGnV0Q/l32mpZ1LuGZxuIDYMN6BPbfWNSJ4eUQ7iP1Mf42yNcC/B+2B43QHrHqBIqw6JIeVhWymNU7FSP1Hi1VKQpSsHvgEjqSHLCT8EPUnoXXYl7u7Hac8i3TWS0l6Qr13LGvxjFiDC1BAxXUqMSvqOP+dU3zCVDkuR5sfiUl3/mGrm0ZazWkBgsEHJNNqHWtDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AM0PR10MB3522.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:153::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:53:55 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 08:53:55 +0000
Message-ID: <28a952b5-f14e-4567-94b2-40d812f33799@siemens.com>
Date: Tue, 1 Dec 2026 09:53:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v3 0/3] Add out of tree signing for swu
 files
To: alexander.heinisch@siemens.com, cip-dev@lists.cip-project.org
References: <20261112133819.251598-1-alexander.heinisch@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261112133819.251598-1-alexander.heinisch@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0253.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AM0PR10MB3522:EE_
X-MS-Office365-Filtering-Correlation-Id: af920835-387b-4733-7fbb-08df4f88a1b2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|6133799003|18002099003|22082099003|55112099003|10067099003|11063799006|56012099006|261102123227099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: vasjvMnLgUlne29NgWHfY5V+NLSen4NafN0fz320asC84c/itOdCpO7t/o7DtPYZnn7LC2lVJdXsiSybgBTDxqqg8dbJumjPJyNPOgs4HjTb9fXVfa4xACdAjs1WhxO2Mxk8XFd9kH8TSatm100+cfrO//7fiTrGzfiZUNZsMOR/csLYHEob0TuTxMWAl1OdP1KTxBrszAV6JfmzmcEd7bV9Tbc2KfWu5Bk34OgYU4363luSGKmPJALOWwqA2yDtDRwDzTnPH1OSK0rov31GXKLvkghc8wNqlOFSDWywTVDDa+AxNOIol8ycum6zyB4PFfd97e2O7A/7jj4uAgKEbpcp51XYyN/2If5KE91OoleZcEraqWXeveko4albhELKFWE5HwGqhJA/j8XQ79Degc6uI5et9/c31Ia1lQmdN9kmFQNoegCZZtLDycv6GAaMPlmCQ/6r9wdM2Si/KxhdkGhMIBBuiRD2Am2dyWuMpW4wNJRpDpeOa5gjHK22BW7M9DBViIDgnrHCPYbGepxeR0wR4YWbBx/UhPppk8t2zIBw3oG33zaBN7ujvbMS1nAJZqjU7ZX0i7KtWtdCQdEfai1cKY/b2LjSyBrNtQgYM/YP9AathP5XM90FaJoNfpOz
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(6133799003)(18002099003)(22082099003)(55112099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEFKMmVFRTlodmsyMnJmbmFlUmJSWEo4Vi9yMWxwSkdNdllORWFKS2ZKQ1JT?=
 =?utf-8?B?bXJsQUZiWFB4T3lOUTBkVGFGdWR0WEF6dkNaeXZXZC82aVB0V20rRHZxVnhD?=
 =?utf-8?B?anNwcWVWRUtlRXU2QVdxM21MN054aDZIUFZFclVTQXFBOGp1M1FqQjRwWm4r?=
 =?utf-8?B?T29mTXBKdTUzbU44ZFNRTldURHZMS1o3RmkvZ2pzRzdUeWVNYVgycmhRL0J4?=
 =?utf-8?B?OGR3L05XSFpZLzQ2VUdjdzcxVklxNFNFdU1yajBuVEY2ZDgxWVZ4VWlhTGlw?=
 =?utf-8?B?eWkrRFlHcVY3YTlHdFBkYU1Qc3BNVVp0c2ZpQnM4RExITmUrSzhJSjhJMjU2?=
 =?utf-8?B?L2E2b2plZ3N1TUdWV1ZQZ082djY4RUoySU5TQVBFMGJGelg1N20xSjZWd1Z0?=
 =?utf-8?B?ZVFDMVIzZ3BnR3doQUNxaHdYV3RpQUdLVFFFcERRc0FLRURuK2Rtcmo2d0Ew?=
 =?utf-8?B?ZlJyQWJtaDhrUFZvZXNDU0xGNThZSVFUK2RyS3I1SnBrMkV0UkJBdm9GRkh5?=
 =?utf-8?B?MXJaNm9GNGdoa0pVQVpseE1nWGNkZys4SC9JRXlXL3RxMTErWFM4YlZRelUr?=
 =?utf-8?B?a1IyN3RVOGtjVGsvWTBleHhJMG10QjZaV1hnb1dzYkZNenFNUVlUUndUcjJF?=
 =?utf-8?B?MjJHWERWT09KVXlPb2N4VzVkSkVRQWFtb2J3MUpOL3oyMXhxYXZZdWQrWVpQ?=
 =?utf-8?B?eWtFZ1hXSW1QK0VyNDc2WGIrYmI4ek5sUUlJdytFYXp5Y2U5N3dWYVR3Tmwv?=
 =?utf-8?B?ZkpvVEdpYi9PMFZvQ1NpbWxWSEthZ2VjeTZGYXluZE5jckd6Rkx3cTNiWWZH?=
 =?utf-8?B?ZjJOdzgwL1gzL3pWdWtqTGQvakFFYjh5Vi9VbGV2dE5DV2Mxd3BOaFVKclZv?=
 =?utf-8?B?OU0zeU0rcW1ycFZkWjJmTnRLaExTVmIrRTJNcEJ5SWJQZjRPZEFoRzJuYjEz?=
 =?utf-8?B?VERuNGNOZlA0bTNrbncvd2tlSVJ4T3FVUjBTYU92bHZYNDFJUHB4V0tHNzZz?=
 =?utf-8?B?ZUZ2VTRhZTNlQkUyV1A3R2F2dUZhYlIxQ3kzaW9OdHQwWWt0Q3FuMlhMckhh?=
 =?utf-8?B?NFV1QWF6clh5ZlViOW1vZExJWENwcVlEaVFRenZBc2FVL0c1NitCenduNEkr?=
 =?utf-8?B?UXI3OVYxR0J1c1JFT1VXRkFMT1d0WEwxMDhWYU15Uk54SmFhZ0FadHl0Q2pw?=
 =?utf-8?B?d2QwSTFGVmg4dGM2MGs1b3gwSjJVNWVUL3lOQ1YyUm0vWVU4OXVFa1RleldY?=
 =?utf-8?B?WXdvQUlRMDNHWE9aS1QzRFEveWlOYjFQVFhjK3lqNVZHZGVnbERMR2tjLzVu?=
 =?utf-8?B?R3VEQzFGd3ZGanRLSHd0aDR5QXpqSVJ5RTk1VEZ6WSthWmpIa0ZvMWFleEZC?=
 =?utf-8?B?Y1IrTHdVNEJNbWN3YzRXeDJNUHl6dkExZ0VKUzcrRCt0bUVVYnptWHZpRjYx?=
 =?utf-8?B?dWk3SFJzWnphb2E4SytwS3pvblFJTnZkcDYyd3RWcFdrTmo0aStEUjdQSkx0?=
 =?utf-8?B?WWplTlJ2S3l1dUJqSTQ0bEEzYWVRcXl2ZzN1ZWp4b2JUUWlMU01UU25ZN2RE?=
 =?utf-8?B?ZjBlWDRSeHRCSHpURUVqN1pzdUIya01YZFF2VFdQLzMwQTY5Nk5WOGlBV21P?=
 =?utf-8?B?NlFLSUIvbXFYNTNKT1p2Y2d3RDQ3UXBRdkNnaWMxeUg3VEwrbzBFWXZqYWlS?=
 =?utf-8?B?Mm5uc1FWT2lseStxcVdpQWJ5UjlkMG1xNEo0MktCSmVucWxCSGNyblpDTGt0?=
 =?utf-8?B?OWZyalh0akhtOVZzRTBxZUh5RjM5RmdXc1NoZTNRcFRGR1hVR1M5aDF1OWFE?=
 =?utf-8?B?aTRpN2dzc0J4WGRiSkI2eUV5bzdMekpDTWNwZkJyLy9ISE5hUmlkdjY5dnNq?=
 =?utf-8?B?bzQzZ0tpVUgrK2QwZGZqTHo1Skx4K2VEUlVDY0c5TUtDVVh3b3RqaHBNYkJ0?=
 =?utf-8?B?Rlo1NVc3U0RJS1Mya29xSHhCUUNGck1odEtRK2d0VlZPUlNRdmZ3Vkxmc09M?=
 =?utf-8?B?aXJ6VmVsSnQzaTBZVm12QW9YWWpQS3JrWmVNVEFuSmw5SzlacG5IWmxHZmpQ?=
 =?utf-8?B?MkEwMnpoNldyTHB5enRJcjlrWGFaUXBxZU1wL0lvOUpJa3JwMGtDZWY0eC9C?=
 =?utf-8?B?RUJ6d3lPbHFMbWNTWkljUWVQYU5rUDVGVmh3VWdQZHhleFRtSkU5aldvZlRS?=
 =?utf-8?B?V3RpMHl4aHRGeUdRUllQWWVkUTVSVVJna3luQmJsQ1Y0WmJXQjBYNzlDbnVQ?=
 =?utf-8?B?ZFRlZDhORU5GNXNabHNadWVBNDMvOE44amZYMWZXTGxQdThPck1abjk2WVEw?=
 =?utf-8?B?Q25mRjQydG1pWTU2UlJBbUlvNHVzdDRzeUxCTjdsN1JxRURCZGpxUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af920835-387b-4733-7fbb-08df4f88a1b2
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:53:55.7518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jXmrB+o8AqbNxyhcnAZBMoTHPSm/BuiGccE0heH+F1wSdRs/jI5pM09KLSiBsy97LbF/gIHt49ZFZ7gAKAENMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3522
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 08:54:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25248

On 12.11.26 14:38, alexander.heinisch@siemens.com wrote:
> From: Alexander Heinisch <alexander.heinisch@siemens.com>
> 
>   Following up a request from [1] I added scripts to sign existing SWU files out of tree.
>   A rework of the existing sign-swu-cms was needed to allow reuse in out of tree signing.
> 
>   The script interface is:
>       sign-swu.sh [OPTIONS] SWU_FILE [-- SIGNER_SCRIPT [SIGNER_ARGS...]]
> 
>   where the SIGNER_SCRIPT interface follows:
>       SIGNER_SCRIPT [SIGNER_ARGS...] SIGNEE SIGNED
> 
>   SIGNEE and SIGNED are provided by sign-swu.sh
> 
>   1: https://lists.cip-project.org/g/cip-dev/message/24534
> 
> Changes in V3:
>   - Made scripts posix compliant and changed shebang to /bin/sh
> 
> Changes in V2:
> 
>   - Fixed indentation to tab
>   - Fixed (single) trailing whitespace
>   - Added out-of-tree signing to README.signing.md
> 
> Alexander Heinisch (3):
>   sign-swu-cms: Refactor signing script to be reusable for out of build
>     signing.
>   swupdate: Add out of tree signing script for swu files.
>   README.signing: Added section on out-of-tree signing for updates.
> 
>  doc/README.signing.md                         |  42 ++++++
>  .../swupdate-signer/files/sign-swu-cms        |  84 +++++++++--
>  scripts/sign-swu.sh                           | 132 ++++++++++++++++++
>  3 files changed, 248 insertions(+), 10 deletions(-)
>  mode change 100644 => 100755 recipes-devtools/swupdate-signer/files/sign-swu-cms
>  create mode 100755 scripts/sign-swu.sh
> 

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
