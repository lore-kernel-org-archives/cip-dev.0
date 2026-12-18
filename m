Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8515.1797592638911256169
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:17:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=bm7QVZbz;
 spf=pass (domain: siemens.com, ip: 40.107.162.53, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZrVHPSAUMjSR71jzUklSRha9EdY77B4o/eoJY3B+cTIGEuLEtZAsCzuqPxyPMYo0WYMHSmAKANwLR4xdMbmzNuNc+uzcVpgwgzzw3K6c378KodXTudIKCw4DRqaZmclhhuB+u5uVjnMN6zsNyT9ydRIUjswuY2uJC5qa4QT/Yyco7RF8bGyOBf7KsyElpW2UjidkF94dxhbigmb/W0+vvIDlnj/ELxRf+AV9w60sZ2EDMWWtwl1rNdMxd2sVwkydX+159XC13cASwEtoxkR5siJDjorVnC1byusJLLHR+PYGpR80BbeiRR5UVKso3xevT2QqAFyGTfyWG6t87vKfEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cqdo1KBybGsXPIk+QWu8kKOYE/sYGiLTIA/i49tyjSU=;
 b=DxHYknlEPUjb5S96xNyihlf35nJZPvMhfgz1RVL7iumqyRfrO2Jga7OyVokNevhS2DUv1ELMGgyGqIvmNHlgsoWLcafdBsqIZ0g6QTao068QOK3LL1IRYRBUmaQX2jqP7/+c11qDhP3FQ8gSi82SymwxQv0YmINPuTYgs4yapYRq/dLLLohSVwAQ2qT7FOUDwzugq+SbdmGRtYhMKy+LOTownQphVs83LHuo/dSzBnE9LtyBnx6jKq6ZMKrL3CDWezVIH7oLcVf2lYwhwJiLII/7cDOQPI62P6Zr5N/kEdHON/SnqeqccRujVcAWDgCYxk6wKNFDij0QoZtQnU0C+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cqdo1KBybGsXPIk+QWu8kKOYE/sYGiLTIA/i49tyjSU=;
 b=bm7QVZbzkpSxzt/p4zE6R4ykn3VbmuUe3pH2wMixtuKsFa0gnNAnCMf6iju7Q1Wg/Ge34y8WXZb4n8XyjHU6ZVRFLQjKK77x5f4TVpjwJsgSakB/pjbX14hTog5yCu4ImeItmNjkzesO+TUkNzFocfY7pgmkL0EgZq2VMY5ftAzUWh34Hg3i/RWGF5NYVpdj2YFC6Qg4cIkA2pJROduysAuj5cXql3y3vdWWnDF8vdk1pUn9czsjxIPNC6V4HE2CYtscOYBahez81sStboZLZsp0NC3wmiSuzPdSmCGCxBwZXWVpmsPCPcYNlgRECjtSzNmZ/nARQcLsPSZrkyUGsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS2PR10MB7429.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 11:17:15 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:17:15 +0000
Message-ID: <34bd2691-8edc-4f58-9c22-b65224b95773@siemens.com>
Date: Fri, 18 Dec 2026 12:17:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH 2/2] efibootguard: drop dead code
 originally needed for multiarch
To: Felix Moessbauer <felix.moessbauer@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com
References: <20261218110533.807704-1-felix.moessbauer@siemens.com>
 <20261218110533.807704-2-felix.moessbauer@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261218110533.807704-2-felix.moessbauer@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P191CA0024.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d9::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS2PR10MB7429:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2441f360-223f-4d09-b400-20f3cbb03b41
request-id: 000ec327-5e38-4d98-ffe8-08df5cf87836
X-MS-Office365-Filtering-Correlation-Id: 000ec327-5e38-4d98-ffe8-08df5cf87836
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261026121527099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: YLKm5wn14aPiTZr0Ir6qdG4X0n85eO/0d/s5n2SOIiXZV9xmPimLfdyEbq3iKc9uuv7TSWwkdLXodW0ciyrajqe+0yvtknIZAgKs8MI1npoxFBi9Impti0pme267UpFtacTZsvi2poT0KvLWvkaHDPlEeGK8oD1oL2KzQvu1+PyM0DXONbkvaiTS9J8Jg38S65g1dhKssQICOfVHvbqlaes+vnb6VUOQOD7QAg+3019SvXm0CQMcH8JVieJF8YXV9Ng5h+Qm7KD4YcBV7oS3E0BysR9DP18rxDC+w69mB5JQKssNPdB2T/bdBiwAz5OyUXksOUeCprd53flZ8VWIreHU4q61+CoUKqCpms4KhCV5uEsxnVzYJxyomq3lutMtw/ZWpASndQZgT8LPGGJU5h6R5nO2mV6jlfpgJNTysS+INBrrM7jzmTNpspNaO013bqt6RXY5YRk4NUR0pBK4Uyt9bzXmgSjzHNL6tUq9rtwPZu5waJ87Ie9LFt7ADQYbIk1tQmFGj/OMauHwujFTIWNlWNhmE5UbpetCGblbn5g+x/OtBeJfKz2j1ToSTmydcHC6fa/EH8cB7+aA8l3m1zI9oCaiRHqpOpzGQejZUXyejn5Ay+FhIqsUheubvUutyVzF9/9b08hx2T49NhDcrZTMW2HcYhKw8xx5Oi7UOLg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026121527099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHVBdlRic3lidWZwSUxpb0diVTRRelUrQzF2TENDQml2UVZUdkFlbUNSdnRw?=
 =?utf-8?B?Y3g3M21wVlo2endXazZyOG56MHI2YUtpMmdhVWVXYTR5aGo4dER6eFVEZDhs?=
 =?utf-8?B?d3hIL3B2OHN1VmVpaEZ6RFNPV0FLVVByYzlyY3RobUtsWm9BSWtGYnNyWlNv?=
 =?utf-8?B?U1VmaWdCMWVMdVlTSXNyRktEZ3I0emJ3U3VNWlUzMVN2K0EwQWd2RzBDVUky?=
 =?utf-8?B?Z3pQRHo1azJodGc4eWlPMFRuN1I4VWJ2RDJHWkVLSDRFNnNrcjgranNabzBS?=
 =?utf-8?B?L1BjS2c1ZUphVm52cGRhejkrdWpicUpZOWxpL1l0enVMWEdEdG1UTHo1bmxI?=
 =?utf-8?B?RVYvaDlPQkNiZlpMRDZtQTg4bXhpdDFUUklVUXZlOEYydmRYbUpXVzhSVWNH?=
 =?utf-8?B?WHd0TVgyV21PVFNBVkJheDB3VnI4Q2ZvWlhkSFI5R1doY1hjZEs1aU5OME4x?=
 =?utf-8?B?ZllQZExTWFRHUWc4cFcyc3hYdzNmdUROYWhEWWZkamxmVWlTMmx1eWNMN3F6?=
 =?utf-8?B?TjBFR3lVRnBQOWhkZ1NYUmpNTCsrQXlKZitFdG50T3BMbDNlYktEZWJRUThD?=
 =?utf-8?B?WVphWURMaEQ1UkpXa2I5VytFVGhKVU1jbHEwczR3ajhuM2ZkQWNuTTJ6S0Vh?=
 =?utf-8?B?MWpYUXc0RFJvL0pSNkcwWWVtbWM0VndTaU1tM1J4ZGNMRFZwRXVlTXl5V1l5?=
 =?utf-8?B?TmNWSDlsTXdYY2dncGdld3AzYWd3Z1IwYitBQWtqYmRIV1FLSjJqZi9FQzds?=
 =?utf-8?B?eHNONWR5aThnRnJDYWRZb1poWlpkMUovOXhUUGxJZnFLdUlsb0Rtb0k4amhY?=
 =?utf-8?B?Njh3SlJlK3hXWFU2VWcwMDRsdW05NldlMElOOXdGUEhkL1JLZEdkeXg1aHky?=
 =?utf-8?B?Vkc5UWVGRW1ST2VWdzFlUHdkYVUwSlFJbVJOZFAxUE5VYS9ENmh3K3djTU4w?=
 =?utf-8?B?VlBqbWlMd29KY2NTSHUwMDUvQXR2MWU5b01ZdENLN2pSamF5N1ljdjJZUzNO?=
 =?utf-8?B?Y0pUYlhQV0xVQmk4MDhMaUtyVHlQQjM3NFNwR3IyNEdWMHZBV01aemhYbHB5?=
 =?utf-8?B?MHJaeFlyMnVQSGJVRyt0WXZIU1E3WUNDak5ZdnZ3cEVTSktBNGxFMlNkN1hu?=
 =?utf-8?B?SGl2cVBSNUNXWU1VZ2h3SHNFR2x2QlA4eTZPU3pwTnlKT2YxbjNoKzhrR0p2?=
 =?utf-8?B?REtQT3UzUHFDRW9xejltbXZDbzVkQ1M3UVpKSnBENDZFUkw0V2M4dkVDaHJY?=
 =?utf-8?B?bmNQVVdkc3BoUlEvUXNpczZkd2YrRGt2WWJoUk90dCtobVdMQ0NaRDExaDZl?=
 =?utf-8?B?YS9idWI1MXB0WHNhM1BLWmVmd1NrQjV6YXpIUlo4VHRKS3FpSU1NZ2FwQW5I?=
 =?utf-8?B?U0h4SlpiUExvN05vU0pqYmgxeHdIZ05WbElsbUZja3A2bTd2ZVRyUkxNMm53?=
 =?utf-8?B?OVh1cWVMdS9ySkpHRHR6ejVZNHBtUmx3cEt1UUdOaUtadWJZMS90QnNoS1g5?=
 =?utf-8?B?ZFRkK3huL0hxOHhtam5WMHdaTW03N1pkbml4Y2sveWUyL28xbXF2UVZUWVlQ?=
 =?utf-8?B?ZFRSWFRxajlVMmhya0JBNkFCWkdzMkZ1aWhvWmszWTdKTXhUQWlQcWpGRk12?=
 =?utf-8?B?d1JkUWJ5ZWRrUjJRblN6Qm5yTWM1Q3c2TE5WekFrdDN1K2xGMzFCRzZ0QmZP?=
 =?utf-8?B?NjF4NTBla1lZRWo0U2dxcWlhanpZVkJVdmpzTFhBQW9mU1B3eHB0YkhEVTdT?=
 =?utf-8?B?R3oxRkwxVHk1d0k0dHNKdmpYekFUa1VvMzNPclNyNkpYYk90a3NRamlXSUNr?=
 =?utf-8?B?WCtRWFkzdEJnZ1ZoZUtudXBWMjVyaUNKd2M1NWlpN21hbTFnVnZ1emp5ZU1K?=
 =?utf-8?B?OTJwMkl4Q0xTUjZVVFQ5YWd0d2Ftb3NoM1hXY2pxNEh3MUg3MEF1WjVWY0tQ?=
 =?utf-8?B?eWVRSWlsZTFtNUNua01wZ0luaFlDUDh1NWVsRi9URVlEemhRWWFUTGlmQmE3?=
 =?utf-8?B?bC85cU5ZeEp5NzMrY2ZBcWxuWXlBQXpSTktDdUlDL3d0S0o1RndTaTJvM0RC?=
 =?utf-8?B?SDBCTnpUemVPaEZPUjBEYzEzdXJmeU9xaHRJMnpCQjA1UitvTVpQRUE0bEV5?=
 =?utf-8?B?ZzZEVU54Y2JYbk5YYWh6Y2NWOFRMY3FNTEN3WC9qZ2VKUDRlR0NJKy9DV0Yv?=
 =?utf-8?B?Ym5PL2hja2tjUDBoRWtXUitRRldTMHd4U25LWHhtSkpiOWR0WTU0WU0yVEVn?=
 =?utf-8?B?N2tKVXYycDV3akhHNnJPS1hOTzJxYlZtcUZaSUNSY2lZaE9OTWZtNmlmcXFn?=
 =?utf-8?B?Q0NPbGk0a0M1RzR1VTBjaWxuMDJoWVhMMkhBemJRZ3ozQzNnSWNxZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 000ec327-5e38-4d98-ffe8-08df5cf87836
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:17:14.9146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aKzhWflbLwkvdagJR6Luhpix6AOYOh+YBzIH11XDap4V9UsGUYZsT+dCGIrsHpbe8ILFbjFpdJSYS0t6XeDcWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7429
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:17:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25445

On 18.12.26 12:05, Felix Moessbauer wrote:
> In f9b879d4 we switched to the upstream debianization. By that, the
> manual setting of the DEB_HOST_MULTIARCH variable became obsolete.
> 
> We just remove the dead code. No functional change.
> 
> Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
> ---
>  recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb | 9 ---------
>  1 file changed, 9 deletions(-)
> 
> diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> index 8c8203f5..83a507b6 100644
> --- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> +++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> @@ -10,7 +10,6 @@
>  #
>  
>  DESCRIPTION = "efibootguard boot loader"
> -DESCRIPTION_DEV = "efibootguard development library"
>  HOMEPAGE = "https://github.com/siemens/efibootguard"
>  LICENSE = "GPL-2.0"
>  LIC_FILES_CHKSUM = "file://${LAYERDIR_isar}/licenses/COPYING.GPLv2;md5=751419260aa954499f7abaabaa882bbe"
> @@ -42,14 +41,6 @@ DEPENDS:buster   = "python-shtab"
>  DEPENDS:bullseye = "python-shtab"
>  DEPENDS:bookworm = "python-shtab"
>  
> -# needed for buster, bullseye could use compat >= 13
> -python() {
> -    arch = d.getVar('DISTRO_ARCH')
> -    cmd = 'dpkg-architecture -a {} -q DEB_HOST_MULTIARCH'.format(arch)
> -    with os.popen(cmd) as proc:
> -        d.setVar('DEB_HOST_MULTIARCH', proc.read())
> -}
> -
>  do_prepare_build() {
>      deb_add_changelog
>  }

Thanks, both applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
