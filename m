Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11336.1797430467598324500
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 06:14:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=e89+XVey;
 spf=pass (domain: siemens.com, ip: 52.101.84.44, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CVrhHMojpCZs7Pt9ZiYA1pxo4HW8t2/3eYJSXAXhnbpdAcRwFtFWyQHHlqkeAQS4HIyuWNsIlWihvGNnvjemNCWIPAd0CL25FIwdycSXucIOTngpnUcwQ5jEFsV3oVEwwolIyIlFCXdW5DBxI/f87rQDfwolv38/hY0kyIeYy/nMnE5OAJYQSjvmxkyZPf5yhl0J6YIiq7lmS8VgDY35cXCDgDIzhgTaijIGIfKZs2XgMSxtaL0Y2K/ytHp5JRxMFfBnB9HAeGP7ic/6DuXW3hHCZXzY+B1xj0S/NeedZ3otFH6YTjh7aLjwFuvQeXX07yWQDZ5IpCks8GFxeuTHkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lIP5CNmvPOeC7bjlQ/z5RGDx7EifHjxpSo4CEjCZs4=;
 b=DVbOSpRqdY8DbEI5t1WRjwxztWvZMhjENjK88N7I8gr3cQqdf2hn2FFNWrrjxzQnjtzblDi9f1Wk6zYH/lXP0Bj+3fv0MWZRQ9PisiUWR1Zy9ivQ+y7jA7jjFGuKIfmBk/qMWXqxovW/LMv1liKvQSOP5SENXslm8BOGVy0sANx8fjNqMJJIdpHKREcOwCvKIIWkEz/XcOPJyrtecQXj1KpREypXXzggC6+5cTt/BBevlUrzpcIDoT36X0HYYNx7uUDYPLEj98u4jUlBxAXNBSKM5C53rOsa9/ck83pPyyyoDOD2juksntd7U2iYFSn9Alh+l9zzdyjBXcP8cePhdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9lIP5CNmvPOeC7bjlQ/z5RGDx7EifHjxpSo4CEjCZs4=;
 b=e89+XVeyzWxwVSbeH1pg4mr75ju2D6TPXG1HaL9T8lMACWcZrBrnTAtQcSxC+16VoBBmUi8D59Eq38x9uT6ioie7lSmvoOgv/5raPQ88GUXBW0cNaIwKP0J92VNZraAOH83SowghXMlVFdPenN76ZqtCEJGFv3k/NShaCNllIb0Fk+9yF+yhwCcuLn4LFdBsXx6Rmkp3hMinMrmgXlWJKrMJ3KWQCQVroV3yqbTnLwHpFLVk/b90q8+eRcLWtkM0qGL4T9K7g6YybV66/1HFO4oobqx9fMWvSYYKHXWiXsyZbJJaPUJyWUK4ZGS2SrUVRxRoT4OPUv3bLgRlwcftTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB9262.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 14:14:24 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:14:24 +0000
Message-ID: <8c0c0dde-87d8-488d-9634-e88d9c824513@siemens.com>
Date: Wed, 16 Dec 2026 15:14:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v3] security-customizations: Use
 ChannelTimeout for remote session termination
To: Gourav Singh <gouravsingh@siemens.com>, cip-dev@lists.cip-project.org
Cc: shivanand.kunijadar.v45@mail.toshiba
References: <20261214184431.541185-1-gouravsingh@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214184431.541185-1-gouravsingh@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN0P222CA0030.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::32) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB9262:EE_
X-MS-PublicTrafficType: Email
client-request-id: 13e9f809-e226-4d18-a813-05e9e08c6469
request-id: a751bb18-acdc-4a03-6956-08df5b7ee346
X-MS-Office365-Filtering-Correlation-Id: a751bb18-acdc-4a03-6956-08df5b7ee346
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|261021121427099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: xt542T1xYiBDCFfWDKdyAqYb26k/tKt8w6uIdNXSb2dBepAzQEsdJu3nbcv0L8OIn8hvDr19QrMyhOsnV3sffXIE14UJquTPGm8opoGkZcfpIW9RayphnX4AsRXdMtEb3uXDeDcsyM7AY8ArRpXOlT5C5nq95nYPZ0lZCvazKVdOFcQmZXa4HzCc+hEQJm3jkYtZbVZcIcV5Mei0Sx6Qh/OrfjDyBBOq04vDKGmMHwwMp+XJSgFSw66FmdnHYMmJ48cYR14zizk4hIu89NfGjjfZAH9tzUBimxrypQHfsMCKgE28h80+E6rw1L1n9Cl5i73Q9CZQ2VkaTyN2uwHxHZkbY29/383O1uvzRd+c1ALzPxvhRHdAwo1l1Aj5tpYi4tTu4nvZNWiLmWKjRH0UsXn5A3dUW8XGYGAvY0pTwSVK0cBRJzhoRMiERNfbi6qfQ8/PSHtsbrFStQRSA21WohD++22eysZNMEeAMXQFH3b3kUgxD3q65S3bXDGlTuBe72g6kHwO5du2yjyz0S/fC2SkMn5Eew5xPUPWfFVW47RXeUtzqXt1jQ+P6ikT67+qDEtLwwRn597hhUuiORrYGxt3HxkTImEzbN7x6k+iyf9k9kOMmGQz4J8bxlHHQd9GayNTA63oF0yrzLNxtow7F82NoivQtsYZNaBRuBD7RMo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261021121427099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UThZUTByU3BiY3ROdStTQXFjbU9OV3hRbUJwQm5ydCtRd0tJcGtWSGNmcWpP?=
 =?utf-8?B?UUlpTTFqZjFjV1NQNVlEeG5zNDVneGFoV1BRMUgrTVdjNnFJTWlLRm1kUUtV?=
 =?utf-8?B?OEJxWWw5cFJWWXMwUG1ROFRyUzdXbFRYbk50d3RRMlB3a3hoRjJRcFVYOUZl?=
 =?utf-8?B?QVR3S1VyMVdCaHo5M2g4WEhPYk1sZDZDSUhMaFgyYytaUVRjK0tzcXhpS0l2?=
 =?utf-8?B?MXM3YTVUNlM1emZyOHR1VDgycG9JenUvWkRNTUVERlgzSVZMNU1USlkwVkhN?=
 =?utf-8?B?Tm9CRVl0QThUeHNQbXczdGZGK2ZCUjlaYk50OVIyVEpISWRiTVlWUU1vd1pQ?=
 =?utf-8?B?ZWkzVTJCR1hiOExkb1gwemJwY0FJcGhSSG80eWtjczFYNXJjdEVMYWxPRFd4?=
 =?utf-8?B?YkQycDZlSHlVWlc2UEw4VExZcUQ5YWdEMjZZL01sWFp2TDMvTkJjcVZnUEJq?=
 =?utf-8?B?SXE2WUlsbzhkT3FuaXcrTlJucGx1VXZQeThiWDlLaUpGS3dRV3JPNzM4V2M1?=
 =?utf-8?B?SjRMdGJNZVVMZDl5VEtFeXJUUjd5ekZtRWM5ZXlWRUFwSk5NUzRoR3VlRGRj?=
 =?utf-8?B?Z2Vsc3FzUmVvL2I1K01VZlhUWEJUT1pNckJLWjZqYkE4NTR5TDRqZ1lhSGND?=
 =?utf-8?B?empxNjNEQm1qc1BDRnAxMHlxVVNraGtPaUNaaDBuVldRRW5Dcm9DOW82T04v?=
 =?utf-8?B?KzUzSUw0K2ZXeVJNK0Z0OHlXWGpwSE95UXBwTVV3cTVSYUdGRmxWS3pKZURl?=
 =?utf-8?B?TkcxWmtDZmNUNXBPcXAvQloxTWtKZHBITzVoYmkxSk1ycisyQmdpQnVtTVFO?=
 =?utf-8?B?dzZqSjc0dVZpMVpUeG5Qa05zdEhVVXhRUFUvTkdVY1VTVzAxQWdsdTdMMWNx?=
 =?utf-8?B?NkRBMmpGWFpRZm9mbVNUY2o5UC9XbVV3TTR5SWVBSHRHZllXWVcyemcyQm1p?=
 =?utf-8?B?Nm9hcnVnQkk2SWY5Yk5uWW9UQ3RJTG1MSEpCazdlcnVMOTJHU1ZLbEt6SjNZ?=
 =?utf-8?B?YXJkVlZqTkZkb2JyTUF1LzlmTC9jUHRDdWhVTG5pSTIrWjRaVTI4bzFQaVlP?=
 =?utf-8?B?QjdrNWFncWhSRHJQSnNUc0tPd2ZiQ29BTy9IMEdtbndMeGpmZ2NreGhrWlhJ?=
 =?utf-8?B?OUk0YmgzV08xa2FUN0ZwNTdxcGxSVVAzb2JvOENJdFE2NzRMV0F0OG5sc0I5?=
 =?utf-8?B?M3hSL2ZIWWxjejRjdmFvNCtQNDRmZDNoV1J6ZHVPZzJuVzhBais0MkFYRTRV?=
 =?utf-8?B?SzN4OTJHNGsvVXByMC9DakJ4T0VuajRyVnJqN1ZkR2ZvR1dpSGsyMk1IRVU0?=
 =?utf-8?B?Y0pabVlJN3JlYjBYdHVhWTdGWCtqVXVtUTh4eW9qWm5wbVpUM1N1R05yMGRO?=
 =?utf-8?B?SWxGc0JYem10STgzRnBnV2QwRmxDeGx4UFZUTzc2WHlGVlY3RzdVSUpCVkRW?=
 =?utf-8?B?N3NPdGRUYVArMldsdjFJNkhRanFyaHhpY3lrd1lGUEs0eHY5aVlCaThyRUdZ?=
 =?utf-8?B?dzZGaGh2SGV5QzRZdTV6VHJITGJJd1l3STdYWkJwRDcrWDhhVWh5Y1BpeGpO?=
 =?utf-8?B?S3B4ZTRIY3l0akdCazNZMitwTDJqODFxU0F2VEpWZEtGRWRwbDIvYmRFeGVM?=
 =?utf-8?B?UVQwM3JVdGxmTENTV05ZTWRwbFNlMHpCckxIeUJicTdxNkRLMGxrMHhONW5L?=
 =?utf-8?B?YUFnZkRkOTFLeGQ5a2l2MEliL1pFMnA0MWFmbXJxZXRsVkZFcDFzb0NJT0Z0?=
 =?utf-8?B?QlJXREhaN25MVnZEMW5lQ3RhTlI4bWpKN2Y0dUpxaFIzYVlHMzdMZW8yQit5?=
 =?utf-8?B?SDVJVUdnRDFheXEvVVJVbFJtVFd1VDdEc2lwazZnTi8zTnlZdUc1eUJNL3dF?=
 =?utf-8?B?OXRaQmVCeTdJcm5aMXpsQ0xkNlpTYjZiZ2U5S2lOSUViNWFjVVh2WDZHK1Zv?=
 =?utf-8?B?MURtMzY0bnRlQkJwb1VZWjcwR3BYdmc3cHhacDY0M1ZCblhIYjZUVis4dmFD?=
 =?utf-8?B?eGdyMUxDZEFLYVprSVNKeVlKU00rSElMZkVESUdSSUpkR3Q4VXY0eXo1a2Yx?=
 =?utf-8?B?TkNlZW02N3U2dGpwU3B5dWVvTjluU3grZ3FNUHAydWRkT0YwSEpLdkw3Rklv?=
 =?utf-8?B?ZkF2Rmt6bUpEbmgxVXJ2UFp3RGJxb25LWDlBSzRQcUJOdHpONkFHMjVYbXNM?=
 =?utf-8?B?SE5DUU1USStQVUVIb0hQOEVRbDk0VlBSSnkvclJHMWFEWTZ2eUw1YlhFWU45?=
 =?utf-8?B?SlFTVEsrMGFoMTZ3dXZQYzBBaDlHbld6S2NKQzQ3R2dEeTN0ZlRST0VZYXp1?=
 =?utf-8?B?aEJLbUZxcTh3QXVmTFJqbFdRbjhPWDVZaTdRbVVnSWlQd3JBaHVGUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a751bb18-acdc-4a03-6956-08df5b7ee346
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:14:24.7613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HJczAO+v3ho7COCSA011mZsZRwvnefrEDhlXZmHqds6ctPAXg98lKF88j+zqQU5OqFu6K6xcJi4V372vF9wwRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB9262
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 14:14:30 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25425

On 14.12.26 19:44, Gourav Singh wrote:
> IEC 62443-4-2 CR 2.6 requires terminating remote sessions after a
> defined period of inactivity.
> 
> ClientAliveInterval and ClientAliveCountMax only detect unresponsive
> peers via protocol keepalives. Since client software automatically
> responds to these probes, inactive user sessions remain open
> indefinitely.
> 
> Move the ClientAlive settings to ssh-hardening.conf to retain dead-peer
> detection alongside other SSH hardening options.
> 
> In ssh-remote-session-term.conf, use the native ChannelTimeout directive
> (supported in OpenSSH >= 9.2) to terminate inactive sessions directly at
> the SSH channel layer to satisfy CR 2.6.
> 
> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
> ---
>  .../security-customizations/files/ssh-hardening.conf         | 4 ++++
>  .../files/ssh-remote-session-term.conf                       | 5 ++---
>  2 files changed, 6 insertions(+), 3 deletions(-)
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
> diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.conf b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
> index 171ea9b..96bdd41 100644
> --- a/recipes-core/security-customizations/files/ssh-remote-session-term.conf
> +++ b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
> @@ -2,7 +2,6 @@
>  # SPDX-License-Identifier: MIT
>  #
>  # CR2.6: Remote session termination
> -# Terminate remote session after inactive time period
> +# Terminate inactive remote interactive SSH sessions after 5 minutes (300 seconds)
> 
> -ClientAliveInterval 120
> -ClientAliveCountMax 0
> +ChannelTimeout session:*=300
> --
> 2.39.5
> 

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
