Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20300.1796908177282276647
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 05:09:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=TxK8IvNX;
 spf=pass (domain: siemens.com, ip: 52.101.66.56, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nw3yUa9TdDjzfkW4J0eSOeR0F9SMnIH18lAXdiF5ohVyVe3jPEtw7FvDbF35PBEfpLbk02ubj8+lL7zUsFR6uAUFRw6RF89wIMVHueXXOARU9r2MF5RkyTaXpEm8AxjwnR/6rmiHlCGS7CLNazts+nqUoUhrbeqAzL6Ywx1a4mIwNPyKVZgDgWyySqcuoqEu6A3KdAZXGoZ1hAKHrhdf740+5ccUAeAh5dEQFz+gzF9Jh5q2AqiNm307+gsWEFf1pLatWIO92ZaZeaaxb4o89e2lc1HRyVVjM1piGQHEKLnoelMAUAi1b30oLccmcYzZ+gpYdCC4eLvcxv5qyroh3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+6NBLADX0xBAF4QJcYJR5ULVOCP4R0e/PBjTN1KYuM=;
 b=DZwsZFKzNrao2MaDlEACiUzWWV/2g3lcvNiBy2OcuDqKDbfmUlPBnaD+GhYnUZBiQDbOEAG2ZLYcqV431aQ1DWTfFAPkhEicu6KFTXEQGVK5PSLaLP/P+5OH1+7WuI1AOoMKR3ik9lkA0HfDxiRx3p1nw3utWnlqGWpUVf7tgfndFKmjIdCi/z2fEVe20NMvrvc6iJKdqObRGYDXUYJejLHQPaqt3KcJmno1btj4/fcl4YFTPTGweaAd3QxxiAtCbom8gxx6c9Oth/K1TkaC9fIQpMZicOov65/CpoFAdIsLExnmMEKY6vsz9SkeQStF//pRSWzTg+j2xchBX3vpdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+6NBLADX0xBAF4QJcYJR5ULVOCP4R0e/PBjTN1KYuM=;
 b=TxK8IvNXwVCgqG9Hd1xxSZREUhYiuWA3eoDGepp+axeZQQ2qH56hLdcNxNOMqKBRKxaJYFsErxU0ink6L55nl01U2P/BwimzGsL154dyy+vX5543dFEG487jFeEQQ/DfsWOHRvHk5oU6aZ0kOYht9D2cSdHUC709T3pV2DQ28C89r6ZujW4TOXtkEapmawvs9oX02oj7G0xvLmYgSdWIbCkLd3XFDumvT1A87gXNV1TMeg99QbzDwWwr8TJOC1NgrRb25xKTyS9E/5q90JdwG5If/Lcc1MQSaFx48CqwIdxLZBmvJp4pRELZ1WiwdKAV9j2sz5kdC9Gu86ZalrMw8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7004.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 13:09:28 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 13:09:27 +0000
Message-ID: <4b955d74-fb00-4715-87b8-30ceb801c2b0@siemens.com>
Date: Thu, 10 Dec 2026 14:09:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6
 remote session idle termination
To: Gourav Singh <gouravsingh@siemens.com>, cip-dev@lists.cip-project.org,
 Adithya Balakumar <Adithya.Balakumar@toshiba-tsip.com>
References: <20261210125807.350053-1-gouravsingh@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261210125807.350053-1-gouravsingh@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::16) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB7004:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2892129c-e104-40bc-8bcf-fea925b4369b
request-id: 29ba8f75-1cf9-4556-2341-08df56bed1f6
X-MS-Office365-Filtering-Correlation-Id: 29ba8f75-1cf9-4556-2341-08df56bed1f6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|18002099003|22082099003|10067099003|55112099003|261028144727099003|261022105027099003|56012099006|261026121527099003|261102130727099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 0JW4zwKoW9uU/E4Ukydo6h4BKcg4Z1uLwrbJPWOg4MZmIGdUkxY3qJPvZIbxqrrue1dxJH7hph9YCorZAyZBRdBF25AX9S5dcavpzUAL471SR0PZfyK7eCa2SLBlNO8n46LFQv87UcwekEqbqob7549ZIJY4N/wWJ1Jd16cnhOUxKTlqC58fErhKTdkllmZXVBvQRhNelnrrYgSTMsFW7XlJ65LmIXpmxvq+8yNjqOCMkBzTSBQWdlY64JYSXZMlWF7UIjX7XR/GgNZ6wHOHkgdQ7k05Qv2yJJiHf4Op6PmPyMDPFJv/dlyayW68Qzs29VdC6IiXY4PdIAL3V42zN2VDJS8CIJLbo1rA/GewZjyYjssgnX8KcofKnTEy0BtRRsCtLPm5PtH25+Awhcpe/d+IeGTguLCMfk25AzMZHgyBdsszasQst1V5xC6HFxtQbmFlg6ArrSZQLAQWSAt1HRiFPczEfoY7vu1cL+X10R1oCDpohVtknD79JWd9HqVrI6VKpfifRmqxoSSkL+cnS5bUlT4EZEXWif4R3tba+U5ZjGzFztj/ISlVIeBtsVrIu/QUOQ3n+TutJ65dvrAQd8J9wQaUebkBTINk+EXZRYtGp0A0V5PQHujw5G/e8Y9J
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(55112099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(261102130727099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VlhDVXRRZGZ1K3loUFdLTGVFbElxSDFKTjlWNzFsdCtPR29vWGU5MHUyY1hm?=
 =?utf-8?B?WFRXQ1NwVTd6RG1PeUl4T2tUSU9VQndQOTBETmNKWTZ0RCtSREM0T0Q3MzdZ?=
 =?utf-8?B?UGdla3JFbFlqSXRtZ0FVRjZDRzREK3luREVMelNrZ0M2ZHN3V3MrT0hxSjk1?=
 =?utf-8?B?M09XajZaaUNJd3JuZGE4OXFNSUFzL1MyUE5CUDFVWmIrUm1SNkRvQm5OYTU1?=
 =?utf-8?B?d25FSEtPSVFoQ1JMOHE1dGQ5YWdBR091eXoyVi9ja3pyenluajdydENqOEIx?=
 =?utf-8?B?bS9Rem00M2RYZHNDRXk5RThCeHlxOG5rTml3RDNqeEZCZTMrNHZIY1A4SzJk?=
 =?utf-8?B?dmdyWEdWSGdDNmRRMUNXa3hkOTgrZko4cFdMOHJxT2RkUnpkRGdQcEJad3hY?=
 =?utf-8?B?RmJqYjE4MS9IeXRrWjJOWVpMRmFSUFczRUlwMTNTMjZrZkx4SXZKd2dwR1FW?=
 =?utf-8?B?MStNNnZlREUzWGJMd0srZ1pxZ0RMZWs5SFFXSWFqalZkanZoaDgzK3R0SUZQ?=
 =?utf-8?B?VVpWamg4Y1psMFpZcjByVVd2ZElJVTFva05KVGtzWjlURGE5UVdWWWJqVW1m?=
 =?utf-8?B?VDUwNXpVdlVDRCs0cUYvZldRQXJ6cTBvaHliNXcxY1pCQlc2ZzZHeGh6a2dK?=
 =?utf-8?B?SmY3cGNqZDJpU2hLdkkvOWF4d3dDam9JM25mQkpCcy93SXFZOEgyNFVKY29O?=
 =?utf-8?B?WWE2UXZRdVBvZ3ZvQm4xRnJnQjRSdkxQOUYxNG83WFNHOTlCVDhkalA2cmk0?=
 =?utf-8?B?ckhlbFhyVkxtVWN6ZGdKNk9MVHdaQnNtc0poSnBDRUNRK2VjdkhKeHNidVBN?=
 =?utf-8?B?UXpQT1c2Qll0STlZcDBtTUpJSDVUN01MeWxtNHEvWGhnSXhqdFY3Qkp1YTFh?=
 =?utf-8?B?QnFqK3dXT2NZdmM5cmQxRzBJT1c1WDhGRzVrQU4wcWEzSG5Vckc1OWFjUzVX?=
 =?utf-8?B?eDNRbXNyeW9mOEs5SlA3VU5qQTNlUVZ3OGZIS242dks4RXZNQnJrRFhBN2NB?=
 =?utf-8?B?MUxoTG4zK3FCRnlYNDMxS3BIY0Y0S1JZV3QvazhWc3VhQW5YNjJ3VzBRbXdK?=
 =?utf-8?B?bGFhUWd1MkxwRzlGbldVRGhrdGs0NzJ3QTNETTFyY0M0U3pwV1RDOWtORmVJ?=
 =?utf-8?B?aUNiUFhPT3pGYmFWd29FVkhRdzZ6ZHZIdlYxckFMUzI0UXVEVDFIa2x5R01T?=
 =?utf-8?B?bUtVekM5Q1ZaMzdhU3I2bDRHV1lJdUFuRmtOTXlQOE4yaUZrYlAyY3FkMGM3?=
 =?utf-8?B?UEJlTGQvT085SjlQNU5XT1dSNmFpYXh1VmlWZ3hpMjNCMjZQMGlVVHZoalVI?=
 =?utf-8?B?ZlVETmFkZ3MvQWJnOWZhaFpUd0RYVTNDRWQwY0hUcWx4Q1VMYmwrQkRoUUFU?=
 =?utf-8?B?UC9CQWxyR0UvbFVodjlkbUlneVd0OU9HVWhDQUNQMkZtRVMwYlAxNWxvVnBT?=
 =?utf-8?B?cUFHT2tzV2grTHFvUXFxNm5aOFBuM1RqdHBkeXlkM1p3T1RWZ3hvWW4yaG9y?=
 =?utf-8?B?cUpJeFUyQ25SNlhXWCtXaTFTZW8xVlJJYzlmYmw0WVY0bk5GQ3RiZEVEMVdw?=
 =?utf-8?B?c1NaNmZUZk5sN1lFQUlUNHJKSzRic1dZQWJpQ2F0TzJidXZwK05FaDRBR01o?=
 =?utf-8?B?YzVwaXNNWjlvdkppUE82MlkxRmQwditrUTgzdVplZXlqaFZIUHVVVkxDbm9h?=
 =?utf-8?B?UWJYRE5JbGEzSURrblNscDI2bUZZZitLMTBiaEtrTFJBZktVNzRxdzQzN1dV?=
 =?utf-8?B?aFVKeUNrNWVWQldhL2hxU0IrU3VURnRyNERHelF4Y2ZqdklRNmxVSnUrVk5W?=
 =?utf-8?B?TEFtYTRNOUg2T0JJVWVhcE02dTFpN3pCd2QzZDl1RnYvSGxJZ2ZYVWMxa2NW?=
 =?utf-8?B?elFvWEFkNVM0R2VHSEx0RnoxVGd4TnJoVkdxTmUvOHd4dmVUOU82VFNlK3c4?=
 =?utf-8?B?VFlPaWxjUWpoRVJkVXNSVFNHWXMvZmtDTzNCMkJud2lRQ0MzT2VGNzZVTG9w?=
 =?utf-8?B?OGlyeS9ab3NTRWQvTjNlVDlaRmNza1BWdEl3Y1pXb2cwR3JGMURtRDVydHVy?=
 =?utf-8?B?dFVLWWZ4d0dIQ0NITkpTcUJRdVk5Mk54U2h4QWpONDNYWjYxRVJFdThCMU1m?=
 =?utf-8?B?WWRZQTBZMHZURTB4Q0ladkNaaGlYSlpEZFN6emxSWmRUb2kzRFk0bG1nTURs?=
 =?utf-8?B?cGl4MFJlMnI2VWRVV0FLQWhMcm90Wjl6alNNalZuUnVRL1FYS1JLQlBxTzRE?=
 =?utf-8?B?WndUeGpyM1R0aDduVUp1V3NXUUgxbXZ2blBnUytsckpaQVB4Z3JtcXJJbXA3?=
 =?utf-8?B?RW9RVnVocW01dXh3MmZCSTBmZGFuMDNXb1JaVnZkRU5GT0dLbVZEQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29ba8f75-1cf9-4556-2341-08df56bed1f6
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:09:27.6851
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KRTSDSZDTQKa3mYzLYLIO7MX3oSr+nqeGtdarjtqePv9yG8fvi5iFf3dbPNePwfo+6dVvLtv55fzP2kicqH7fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7004
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 13:09:43 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25322

On 10.12.26 13:58, Gourav Singh wrote:
> OpenSSH ClientAlive probes detect unresponsive network peers rather than
> idle users at the terminal prompt [1]. Consequently, the existing
> ClientAlive configuration fails to terminate idle SSH sessions when the
> client host remains connected, leaving IEC 62443-4-2 CR 2.6 unsatisfied.
> 
> Fix this by replacing the sshd ClientAlive configuration with an
> /etc/profile.d/ script that sets and exports a readonly TMOUT for
> interactive SSH sessions. This aligns with the CIP security test
> suite expectations [2].
> 
> [1] https://bugzilla.mindrot.org/show_bug.cgi?id=2627#c4
> [2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/commit/13a574222450323951c4ead8b02bc8f3d4b231f4
> 
> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
> ---
>  .../files/ssh-remote-session-term.conf                |  8 --------
>  .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
>  .../security-customizations.bb                        |  6 +++---
>  3 files changed, 14 insertions(+), 11 deletions(-)
>  delete mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.conf
>  create mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.sh
> 
> diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.conf b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
> deleted file mode 100644
> index 171ea9b..0000000
> --- a/recipes-core/security-customizations/files/ssh-remote-session-term.conf
> +++ /dev/null
> @@ -1,8 +0,0 @@
> -#
> -# SPDX-License-Identifier: MIT
> -#
> -# CR2.6: Remote session termination
> -# Terminate remote session after inactive time period
> -
> -ClientAliveInterval 120
> -ClientAliveCountMax 0
> diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.sh b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
> new file mode 100644
> index 0000000..566f237
> --- /dev/null
> +++ b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
> @@ -0,0 +1,11 @@
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +# CR2.6: Remote session termination
> +# Terminate idle interactive SSH sessions after inactive period.
> +
> +if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then

This is limiting to bash sessions, right? TMOUT is bash-only? Then what
do we do for dash shells?

> +    TMOUT="${TMOUT:-300}"
> +    readonly TMOUT
> +    export TMOUT
> +fi
> diff --git a/recipes-core/security-customizations/security-customizations.bb b/recipes-core/security-customizations/security-customizations.bb
> index e5855a4..68c06a4 100644
> --- a/recipes-core/security-customizations/security-customizations.bb
> +++ b/recipes-core/security-customizations/security-customizations.bb
> @@ -16,7 +16,7 @@ MAINTAINER = "cip-dev <cip-dev@lists.cip-project.org>"
>  DESCRIPTION = "CIP Security configuration for IEC62443-4-2 evaluation"
> 
>  SRC_URI = "file://postinst \
> -           file://ssh-remote-session-term.conf \
> +           file://ssh-remote-session-term.sh \
>             file://ssh-pam-remote.conf \
>             file://ssh-hardening.conf"
> 
> @@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append = ", libpam-passwdqc | libpam-cracklib"
>  # Append systemd PAM package to limit concurrent sessions in Debian trixie
>  DEBIAN_DEPENDS:append:trixie = ", libpam-systemd"
> 
> -do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/"
> +do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profile.d/"
>  do_install () {
> -    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ssh/sshd_config.d/
> +    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh ${D}/etc/profile.d/
>      install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_config.d/
>      install -m 600 ${WORKDIR}/ssh-hardening.conf ${D}/etc/ssh/sshd_config.d/
>  }
> --
> 2.39.5
> 

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
