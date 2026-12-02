Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34521.1796214741693452748
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 04:32:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=BhA8N0YW;
 spf=pass (domain: siemens.com, ip: 52.101.72.64, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mMBuXDQAsVO2CHd4ocsR+1O2bh8KFCnT2AMzgHh2F3xCAsYA7zlKlwvtb6VAXNvwUB+dWIKRmZomLUZiYHJHljC37l5BgOjReU8g+JCu65uvFOYOOabxNG0BYI37P0OkoIzvW01HwjAe/QSeP5oKV//NOgKb1BrIyUQA+BiWeWQe6Jztm3wRJMgi2guLM3mIp41/FUQub5pwesXiEtjWgMWWe53acBMEGChyKOImCacbY+DNjxqAyBhNFy4yaDWFkdjCGWqYWdUFGfSpa3k8pBI6mtuIfHELGboAg7bPjnLwXYNH42naEX48VN5D85YpW08zWX5WbXdQk8Vn6n/ygw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g5Ojz5JPTD5cvY9NIuDjQbjiMpetRo67LsdDT/tYCNc=;
 b=RXB7guRRG5SQbbmnMXawbB25gsql8Ehy2Ri/MWHW4KDbrOkSuKT1Mde1YR1xhHRpg+bbJfDEHHIfz4AG8Mc127b1OFrBCIJVRAgqcjtYXIk1Bq/LUnsdaoFt7945aMiFPQpYpC5QfQWplUjRU44s0U8w3SMagVY6vpBhKUW2g/2Bdn8qmN9f3JmrW7ZaO6KkglSkmx7W+SqqhxbER/3rbGYqymL0ADdhjpRC9lZhRA94oTdafWiF6VXIJBf1MyNVcClGv6rdGi2FZ820zbl9E826p+fcwl74j+z2RBT/LVTONbEPcyen5F+HsbY25JTZZw1S9OYHwQ/mTLak1RNqpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g5Ojz5JPTD5cvY9NIuDjQbjiMpetRo67LsdDT/tYCNc=;
 b=BhA8N0YW9/GdgOYE2GdxbETPvBgKJOyvSWoxFIOj0CmnomFiiFycg2ZRjUpgi9aUhQ+MAFsnk5988epBKef1RqJezDWTbruBwsY59M8d85Jo+sGXb/pyquzMxJ+USYFo0uxOnlBwJYM6ojLL4Ztr/9DfUE+pLeJVSlzJ6dKeFlFgzBKvc0YH6fGJen6dY1BtB6ClzFwHJIfKQypmuM2wlKMBAxHpG9HyE8NlmzC9HPa7+VF41+bhlz6jsyYkmRoyC1cjI4Z9GpamNKBBbpBpksy9odL3Q72SQhFuEr4z7go1qCf8TOuDlr0vzttLuDwCVXx/olSsjtXMDUs3qDw1qA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV1PR10MB9186.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 2 Dec 2026 12:32:08 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:32:05 +0000
Message-ID: <57b82834-87ea-4e34-8de7-6903183b3be4@siemens.com>
Date: Wed, 2 Dec 2026 13:32:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [isar-cip-core][PATCH v2] factory-reset: Avoid
 unconditional stop_watchdog() invocation
To: shivanand.kunijadar.v45@mail.toshiba, cip-dev@lists.cip-project.org
CC: kumar.dinesh.h95@mail.toshiba, kazuhiro.hayashi.f74@mail.toshiba
References: <18ECC9A7B837D18D.2105781@lists.cip-project.org>
 <TY3PR01MB110759170F0EBEAA4A13BF12BC54C2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <TY3PR01MB110759170F0EBEAA4A13BF12BC54C2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0114.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV1PR10MB9186:EE_
X-MS-PublicTrafficType: Email
client-request-id: ce28fcb0-597a-43e2-a53c-0a1fe330e19f
request-id: 85bd029e-b39b-40fa-be61-08df5070466b
X-MS-Office365-Filtering-Correlation-Id: 85bd029e-b39b-40fa-be61-08df5070466b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|55112099003|261026140227099003|56012099006|10067099003|11063799006|5023799004|261021121427099003|261009223027099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: n9bWarrXJFLkbf3KO9w6deMcMouhg7u95AWP7ikBhIy5/rFbTS0Gbj1uSJgEo2pQkDQiAUFA8a5pAGiGWKnB9M7H4AxeNK/uOvDv1tNrU5Wap2FD+81/dXGggI+A7l3SXIP8leQceaI9bkRyF+9ls397uKW5HeX5uQxqVsT2i0OzxyuTO1lKkd5GbwTwBLDNvpftd26wjU0UyRTjabGDGr/l94RMca1OyYjoZxfOzzbMPIvgRwIBX0ruODLSo2Xn2GMt8KXj2kO2wo1PbmO3jSRBOoVupBIk6AAmWUi+ZfHi3gJybWvqGClwYj/3oABlLBx82ikX50/5eSHzlJbOvqzSiDEz2jyU4zWM6ZqV65wIGZwE73Yt3jSX7KLnY+5Q6/IEsHexy3G0kimqAVPvI59zC5uBW7y63XElW2nWjn4eUwZgZdVrWbV0kbTrDJMTGloKGamhCMlqzFa2/tAUzrg36h98YOrEzvo8RiTDC9Bec6bIWadQoPFDR6/xSHjFtxHmqXgaU3b6xs+/KoufA7LNlHQ1dOZehkuO/Mvu9Ql7jdi9H6Lp5Y2o7qmRSc0Yub21fb/RCLA7WKuo/r6a49WIldw7NEP2UDYUNxqhGSfeGSasAePeWMicjvYcH8BhOd+fkki5o22mrS9GZje7ANQUpmxgZGuHdZd01hJj+GQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(55112099003)(261026140227099003)(56012099006)(10067099003)(11063799006)(5023799004)(261021121427099003)(261009223027099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PG5x/LFVhLSxl0oafoucRiiHpjaeEsj6Y5wOEAz7I1hkjnd6U8ACgOmbGULn?=
 =?us-ascii?Q?Xd7mZsNwe0ArH4hhsFVpG5ZiuQAuJrvpnQZXuYZOZkS3/9RgtM0W+tmTysOE?=
 =?us-ascii?Q?7NJtUV8tdjh35CyKTT5jEP5kgshy62RBh1EZwkrB35DuQ2I2TG+x04VGTarK?=
 =?us-ascii?Q?XTTGEIIJlrybNMj+NtZwWyxrui8EPUZDlirFqP9htW8vgr1v7nDkYHDliAj1?=
 =?us-ascii?Q?E60cT98uzRQTD+rIzvVrCVPk3jYQ/od/tUHDSy7gAVa/z3YSEAz+7zziD6/v?=
 =?us-ascii?Q?D8GjKWoZymZ7tC2tkA/0yVCl38X49QziW4oNsjM3HWVKLQwsLroBJOQuCupo?=
 =?us-ascii?Q?Ejgrza3QQacUrqEElIClkp34eXSnz6me6Jm48a0rwn2a0IWrfeqj3ur5z5O5?=
 =?us-ascii?Q?V/Xytq7Rr7ivpju3afClaPnCmo7s+F3/Y/WL3iMv3MYT/S3XtsVyL2UGjjC5?=
 =?us-ascii?Q?3kdkia2zV6lSUNTSGOoanDtzp8PF3zEK8MW4oA5rOW9YXQHuIhhWusRedv+p?=
 =?us-ascii?Q?A6O8VV3ImFYEVs4Uw4RurIqI7CjciuSZyt0c3w8wCopkQlnZONyURKk1b+3b?=
 =?us-ascii?Q?2/TM7z9KyHFk/sAjY5TZiOxi6UxIg7e4KVLEhdLNlCdLC3kSfx6T024y6bsy?=
 =?us-ascii?Q?wDgBlynnKCPY7yJ3vzWHnKbHYcsh959EgWn3jIRHRXPeQs94heE2CcByRJ9K?=
 =?us-ascii?Q?zfCMb1VlEGXPD9jGAfpb+1sKAP0PSNQVWbLHjHTRsywADRWr/mNHq98F/6Za?=
 =?us-ascii?Q?bVFuoAXMmLIylPTB7ECvEMQolkXN6V6ExXZbSCuAMDw/+aa2bkno0Ltg3FFT?=
 =?us-ascii?Q?W9ZokYV9lPrF/GjRL2v6NFI8TrlMr5bB0r+mJtIrwq4ZKiecl5ZXRcSQYH75?=
 =?us-ascii?Q?jVcfCfNs1QIe4I/wVPYmowPmRzPMUTVfTq4hEaO/6negO78sgOw2YJoC+S0z?=
 =?us-ascii?Q?y+OQzzJAOPQzgxayER/jRjopRfewioBaXqKjETvub8djorniV/BLBGyWRa9f?=
 =?us-ascii?Q?pkpP7oovkWnfvAGZJ+bedclmTqrS7xX17W5O1djYklNm8Jsm2Ch0TVw3mOR5?=
 =?us-ascii?Q?+pc4lF8xYDcaEjY/aCpnhKEbMuFCZwpcBq1DfgukeddxccPQgh+dxHPeRdoN?=
 =?us-ascii?Q?PQ82TzM87tHeGs7tLZFzEp2VWROB8tfIVlvTorPk+P60J2FeQtqHoWVV0zoD?=
 =?us-ascii?Q?e4/+7hLsUlgDj8P1DRhErBVPfSeSGjFYu1GgmdbvdG7cUwXT947fYCWxqIWk?=
 =?us-ascii?Q?cUEWoRWSsdaVuJmZ7vPP8+CAuYWjDZxek8OXk/6ABvEydGLFuDypZ4K51ppm?=
 =?us-ascii?Q?UmSkGxuRwVUw2tNLOxGmTl5Gbp2Gn6E/ccaMleqSz8dvdNXRnGjvnL2uLSvY?=
 =?us-ascii?Q?X0XJhzRDSjK53zGR8r3FlsZ48g9Y7AwwHuCx/fdN3GxqX57himeyi1XzMy1d?=
 =?us-ascii?Q?LWHjb6VZfETnJ8YvDSNwlv9K23yBwcEknDPfqD7H1rA42FGZ5kosmgszopwr?=
 =?us-ascii?Q?ELnGtFEghYgU/sRsvm2lUTHs/QdbrskLNOeL4A/sICrtboYCh1DudJxuaNLV?=
 =?us-ascii?Q?oTr4rSoh1qLbABqOysq8B5iriufsUGKO+9ZtExfH2HHSBJKxVn2hOqtawDJg?=
 =?us-ascii?Q?LRUJeA3byFn5/+DUC6GRbcqYh1oSCcPgMyTS2RrQ8Xhd/Ceh+GxWRceM7YcW?=
 =?us-ascii?Q?/GkH5lqDlddDlTSwIzBsXc3qWj0Qui0aw6mYSHbc1pA76zgBnemNhz5sEtD6?=
 =?us-ascii?Q?p3ORwn8XgQ=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85bd029e-b39b-40fa-be61-08df5070466b
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:32:05.8709
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z3w169O/oAVjfhQGdWMlXEZzYsuCvao0F61zzhl+jmL42lPpg/Wj6MokkahjGQdnT9lvBXJ1N8qAXO3mxhOuZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB9186
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 12:32:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25279

On 02.12.26 13:25, shivanand.kunijadar.v45@mail.toshiba wrote:
> Hi Jan,=20
>=20
> Any comments on this patch?=20
>=20

Sorry, forgot to inform you - already applied.

Thanks,
Jan

> Thanks & Regards
> Shivanand K
>=20
> -----Original Message-----
> From: Shivanand Kunijadar via cip-dev <shivanand.kunijadar.v45=3Dmail.tos=
hiba@lists.cip-project.org>=20
> Sent: Monday, November 30, 2026 3:03 PM
> To: cip-dev@lists.cip-project.org; jan.kiszka@siemens.com
> Cc: kunijadar shivanand(=EF=BC=B4=EF=BC=B3=EF=BC=A9=EF=BC=B0 DITC_DIT-OST=
) <shivanand.kunijadar.v45@mail.toshiba>; dinesh kumar(=EF=BC=B4=EF=BC=B3=
=EF=BC=A9=EF=BC=B0 DITC_DIT-OST) <kumar.dinesh.h95@mail.toshiba>; hayashi k=
azuhiro(=E6=9E=97 =E5=92=8C=E5=AE=8F =E2=96=A1=EF=BC=A4=EF=BC=A9=EF=BC=B4=
=EF=BC=A3=E2=97=8B=EF=BC=A3=EF=BC=B0=EF=BC=B4) <kazuhiro.hayashi.f74@mail.t=
oshiba>
> Subject: [cip-dev] [isar-cip-core][PATCH v2] factory-reset: Avoid uncondi=
tional stop_watchdog() invocation
>=20
> From: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
>=20
> Invoke stop_watchdog() only when start_watchdog() has been called previou=
sly.
> Prevent unnecessary stop_watchdog() execution when the watchdog is inacti=
ve or when a factory reset has not been triggered.
>=20
> Signed-off-by: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
> ---
>  .../files/factory-reset-script.tmpl                             | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory=
-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/f=
actory-reset-script.tmpl
> index 3216dc9..e9c76d9 100644
> --- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-=
script.tmpl
> +++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset
> +++ -script.tmpl
> @@ -93,6 +93,6 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "f=
actory-reset"; then
>          esac
>          log_end_msg "Reset device: $target_device"
>      done
> +    stop_watchdog
>      log_end_msg "Factory Reset"
>  fi
> -stop_watchdog
> --
> 2.39.5
>=20
>=20
>=20


--=20
Siemens AG, Foundational Technologies
Linux Expert Center
