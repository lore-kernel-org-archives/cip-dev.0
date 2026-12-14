Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.75036.1797254994646603083
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 05:29:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=WWoMMjNT;
 spf=pass (domain: siemens.com, ip: 52.101.70.39, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xWT7vxRswRHddRpqLbYRqhHhDD1nZ5gJv6ddh5HgQ8j02ITpKg8vwW8SD8yR84Qvehqr4wCt1Q3CNhYW4Po/+fDDkLSqUM77f6K77aYCKan5O3TM0L308Q/Pcehp02JrCEGmk51mj2OfC+1jdhuCOzOYwJuA23Xeqk7Jx1NqEkNKwAJrzMnN2AO8E09hHlGosxBnJ+Gz1jP72a/UjZFRjd2SpRlzqCK+Iyc40SRFk2mW464NIEvC64BX+P4WZOyVL0f9E6jRT/QQ8Sgnm9kths1p1+g7X4fVl9ksS8AIKJwvAiQB4+VxFGxSPLZzZQD/6J3lP0lHNw1t4UZzkIdSJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0VkZySOs1DyJjI6lj5DfLCPawjBFYOJOXeHGPDp2RKA=;
 b=YzJZ+bOJOOzLTbbVurL5ohuvaAh3I1QQFH7xjgtF0nW9VMMVwLB/0iKJppEarwL5s8WWH/yXPDPP4DRSpEe01YDQi+HeQi7aq5fbQtn5KyjfAmGqem3HeUBtSflUz3J44DWnGbxCc8BMGH81e/a1n3UOGbva9w+2vtpjI+r2eXqinaFy4Lm9Ady2rmSDuYOz07Zr9Eh6w9NqjwJUnNo95sHQJd01UXtfRt4BGAFQ1PTi2UjSAg5B1FHGizBNDWYkzrWZOr210hBp15YFRpE98wzYYtWYElIkHt3I69cfqexUgc30CvyOyMIQG+BuIUYaPEDhqxN4xWZQwKh1Ps6QBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0VkZySOs1DyJjI6lj5DfLCPawjBFYOJOXeHGPDp2RKA=;
 b=WWoMMjNT4kli/D56coaai7uJQ8+ETNDmk6BTdVb+VXuuEIH1pJXEwAETLE27+AUu+lygYMWqm8TtSZYnYt5unxP6l/VANbrdS7KCohNmBJ170rOOLZSTQcmqp3MtQJ+YuOPUxe2dJSQZOw5sXKiSp7xC+oo6n6PEsym73z+slSgeCDKOWn6kx1kvN8DecrdZMZQrFC181AZcFL5dBRMhGnwigWEYW4YV5R6cwyev5tsHLfAU3yqmLdrWlxjYTy1mhXecaMh8mJjRZWHLr8Qvdt1Q4s61R89XkkYfvqeZr9BKaBAcfMu8fxx7E5ZCoEH7Q8ALUVzoLrP3VnTwUj8QlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB5952.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:28:54 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:28:52 +0000
Message-ID: <e2975cee-1c67-4477-9122-5a064b588089@siemens.com>
Date: Mon, 14 Dec 2026 14:28:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v2 1/2] security-customizations: Move
 ClientAlive settings to ssh-hardening.conf
To: Gourav Singh <gouravsingh@siemens.com>, cip-dev@lists.cip-project.org
Cc: shivanand.kunijadar.v45@mail.toshiba
References: <20261214100504.522254-1-gouravsingh@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214100504.522254-1-gouravsingh@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0045.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB5952:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2a67ab04-383d-44be-a65a-4e3eedfeb88d
request-id: 66c1fb20-c769-4719-10b4-08df59e6320d
X-MS-Office365-Filtering-Correlation-Id: 66c1fb20-c769-4719-10b4-08df59e6320d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|6133799003|55112099003|22082099003|18002099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: sLCODArQ3s74nKg21FkPJqJw8p6tTFfq1DpDuFLHebe6Fo5eQotMZXGVOzCl2EHSZTQ7NpXZ4Tijffm4qNmNnP0w+B7HeT+NSrhGOEXofupE0P/MIpsgkKCkeTvKUd8O5VtphfzKZPUw3XW2WXT+4aXoYWLUdO/PrVlO/azSGyurXsrpjF38LabNpAzhBN6HUPTXYwxw5npwpO5hYw73He2+upkallVqpu1mDgv8hKxQk76xIlUN4+0Twk3WTQjCEOy2q2zwYFpIfx1hnL0tBmBRxf0votm5hnQAYefrjRjP2tJnFXiKNT/JIa+y5FsN4EqqIv3hE+XSrnMFG+ZrHWoWaLLqu17pJwBEqFBJkvNgFB8qxhoxNiFlxtubNzKfeo1h8vybpYZEPhT/YTYtgFj0YE5ffXifLiqf55fjzrFo+UuO7ww87LAFQ/fm/vHc36nqMAn0ywUT0i45Ul/PF7MvzxSO23C2Uh/PInoZRcla++GckjJbYkclL5Qkw0XxRHbF3zyHMhPffDLxfHCTAMMt3zrPaZxNoiY4/jJetKxB0iD7oGjNJ8z8yYUvjWzgzq5Wu6iFbq/4bxVXmiD1x5AO+OlAXyXoj98dQhYXi6l8TfcGZX/7gBAuoHVuGoEJlfLF56c/vifJjVjNkuWo7T7N7TyWr5ljNJTI38D5jvc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(55112099003)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cGg3YWpOM1RTeEdEcm8rUldZdkNaLy8waFNMcXJUQ0htMDZVVzNuYlMvMmcz?=
 =?utf-8?B?ZVVqeGRQT3pldDhBcWhnOXFucG9kOWxVOUdSNjV0cFUvOEdsNDE0N1prY3Fj?=
 =?utf-8?B?T1lYaTZNNktlbkFrNEFRamJFcXplQVplQzBYVG91b2hMTXlydE1YUEhwRks4?=
 =?utf-8?B?cWlOVWNydHlyVUdQMXB2ZENKL3NLWGlxc3o2cmxoL3RWMmdIYkpEVEY2RWZx?=
 =?utf-8?B?VUY0RmlsQjkwN0NsemNva0xiN0s5dUdSQ3BUcUEvd0RFVndHOWpqY0ZSSDdI?=
 =?utf-8?B?RFFZZUJJcHdTYWlTWXZVK1ZFZ0RiUkcxWGNOMmpBZm5sYUFibmVGR2haZFZJ?=
 =?utf-8?B?WUQ5QjZqbGZZdU1TMEI5cDBveEdiSEdKTmJ1R3J1ZE0yTGVTNlpOOFZqQkVN?=
 =?utf-8?B?OXVadVIxR0YwbHJyajBiQjJqa0VqdWRMWU9MUVB3TGRCejQ5a29ORkZGa2Iz?=
 =?utf-8?B?czhMWDkvd3hHcllGc1FzV1lkT0d4SmtTaGlTenp3eXRkSmw0UHkzL0x6ODhN?=
 =?utf-8?B?M3BWb2ZXU2hJS2RuVE5BdXY5Smh3R21UekEyL0xyTVhBTGxqTGI2L29sUTdL?=
 =?utf-8?B?REk5RjNMYmNDRzZQZnJ1bnJ4My82d3RIaFpCdmFlMldETXQzOWNTZ1A3U2lZ?=
 =?utf-8?B?WG5haUwyK0ZUdTVRQW1vTWJjYkFpVEZScEc5K25GZXdzZHN1TElhWWRRckxh?=
 =?utf-8?B?WklGM1QyWVdmY1E3U2pEZitINlhCQTNkeGpOKzFRbWtNK2pyYUIwdVFGbVo4?=
 =?utf-8?B?L3UrdmR4TGZYR00zR2F2bDhyMzRmUW1TNGQ0Z2FiSG9EVEpidWM2WUJpa1ow?=
 =?utf-8?B?aDVDOGhZTXBBRnF6ZXprdjNxRURUK1FZUUZKaEU5Sk9RNHdLaFliZjFhTzRz?=
 =?utf-8?B?YWdmdmhlam5OKy9VbEgzQXE0UGxPUUM3MTNDVzVUQURyVU5ZaytxanBmVE1H?=
 =?utf-8?B?TnFQNUtsV0QxcE9naXI5OE1uRlZUREp0UHlSUG1yUld5VmRCQWFUNWExUWFZ?=
 =?utf-8?B?ZVE4SDJXZWNzalZHRlMzZGJxMGRiemRaM2VxQ0ppS25xVGUyaU5jM1pCZGg0?=
 =?utf-8?B?eGN4dzZlSWpBS1RlQm1zb1hHWjNWd2M2TnhKemx2N2JvanZnN3QydmdqWU1M?=
 =?utf-8?B?YTRlUVVaL1IzaGg3NGw4Zm42SW45cFAzM3JRSzFjNUdPRWxSUjd1V2IyTmhL?=
 =?utf-8?B?cW9NUnE0b00rakQ2R3ppTXIvSm9YRURYY1NCVmhhNHpHRXVuRHBHWkx5SHYw?=
 =?utf-8?B?elZKUGtFTlNtRjMxeEU0NjlFZ01mZXp2bmRYU09IUU9WNTE3aTR0OFBGTklu?=
 =?utf-8?B?c2pscUdkRnV1ZVdVSW1rZnVkdHdka1dTYXFxb0t1bnJQdS81M2RVb0tmRXQr?=
 =?utf-8?B?bGFJR0E5QnNKTFFQT0JDRkhWVWlrV3FDNWdNMVBpMGFvTzJ1VXAyL1VnbURK?=
 =?utf-8?B?YmVuRlRMQnp2dGdJZFRxQ09KcGwzblMyNXpRRVZsRkFoNHFhMXJ4TDFwbndB?=
 =?utf-8?B?QXhld2hJSi9ISWY1Uy9vWXZHUmhJeEdaaTZnbGJRd2hTR1hQU3J0eThJZ1NN?=
 =?utf-8?B?MGlJWW12b1V2Ym5wbWtlc3orNGFuaXRBZFFucHJmWHhpNXFYcG9xZCs2cVZp?=
 =?utf-8?B?RTg5eEZVWGNTOTZTci9Ud21FT3IxYkk1RFVOdWp4UFY2Qnd5UHA5d1V0NUI2?=
 =?utf-8?B?MnZrUVEzK2c5eTM1YjBBeUZDY3JFclhFY2h3NnpSeWprSEFPNkdzZlNEazYw?=
 =?utf-8?B?Uy9nOGo3NVRBNFJOZTJYS1padCtEVDRWUUZpV1FScjV2ZnR3WDdsOCtmQU9D?=
 =?utf-8?B?ZmhFODM0ZU1YalVWaTNSMi9wTmJ3bW51TVFBNkRGODlZL3M2bUVEeTVDZXRv?=
 =?utf-8?B?SmxDQXMzSHp1WEpLTWhaUWFGR29qWUNBZG1OcmVBdVpSSFRWUjVTM3RwZ0Vx?=
 =?utf-8?B?L3M1Q1VDWVlOdWw3clRaL3o3VVlUcXR4a3AvdEVhajc1U2FGYkRCY2ZvU3ZV?=
 =?utf-8?B?TDB4eSswbThGTWpMQjcwa2dCNUxNTm1Kcm1kT0VRL1dYaHMwQncvelJ2Qit5?=
 =?utf-8?B?cllDL3ZCNTNDNnFKdVhxbm1PbDZEZDliNVNiZ0I5bnp2ekRlRkZCajF0Qkhq?=
 =?utf-8?B?UEpHbTQyTnRDczUwd2l2MEtaOS9nbTM3UHJCTnhDOEpVdldxZE02K0dNUjdt?=
 =?utf-8?B?MDhVNDIwa1JnMXhoRWE5by9CczM4eFl4YTdseDlGS29jWlRxNmR2c3htN3ZF?=
 =?utf-8?B?ZW1POHYyU3ZvcjhVeGV1c2VtdHhpUkM4TDdIZ3JTWXJ4QzhuNWU3dmlOeXFW?=
 =?utf-8?B?WmluRVphc2VNSUcvN1VtQ3hIK29WVkt3aVVHSWtGb2hVY1R2VThVQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66c1fb20-c769-4719-10b4-08df59e6320d
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:28:52.7729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I8Q3aKNlOFucz9mH6mGAtTpDhdiHmKSzuvmncsdDWHKwu0JYXewdOGd4UnDnZELzPxTBC2uJ0cLFSBs6knn5TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB5952
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 13:29:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25374

On 14.12.26 11:05, Gourav Singh wrote:
> ClientAliveInterval and ClientAliveCountMax are used for dead-peer
> and connection-health monitoring rather than user inactivity timeout.
> Move these settings to ssh-hardening.conf where other SSH hardening
> options reside.
> 

"Move"? Where is it removed from? Are you missing a hunk?

Jan

> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
> ---
>  recipes-core/security-customizations/files/ssh-hardening.conf | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/recipes-core/security-customizations/files/ssh-hardening.conf b/recipes-core/security-customizations/files/ssh-hardening.conf
> index 3699370..5e41e1b 100644
> --- a/recipes-core/security-customizations/files/ssh-hardening.conf
> +++ b/recipes-core/security-customizations/files/ssh-hardening.conf
> @@ -8,3 +8,7 @@ MaxSessions 2
>  X11Forwarding no
>  AllowAgentForwarding no
>  AllowTcpForwarding no
> +
> +# Detect dead/unresponsive SSH clients
> +ClientAliveInterval 120
> +ClientAliveCountMax 0
> --
> 2.39.5
> 


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
