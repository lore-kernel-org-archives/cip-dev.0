Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.17])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11311.1797430419551723851
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 06:13:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=EKCd2TYo;
 spf=pass (domain: siemens.com, ip: 52.101.65.17, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GwWp2lVncpzwdxCIT5H/G5nr+0GkbTDoEV5rBzIFiuSwaVFYqu5qpzngxaZ1jI6+rQmpxJLk/f5UmyY9PVi9ivVltT7m720TCF8BmPakjMaXekvn7lMFUgdvfJhBZ4LufYHjEY1aKCSwxyC8vyhJg0K6rGeiyaIJ6wB1vnFl8G9uz3a9yUK7wESeXYCJqoGw1N9JU8XKCUEYOsLZ5tINfiGs7+vR0eUN6zgVzYRw8gZZysJIo3GAqifuuN2ER4JYVdJ7w+JoTQimFDxjbn5bwCx5UFKdEfRQmWb+zhzc7n3lfLVylP74DAJqw0FJetkHcdIVHvosWgI1A0DN9hNZjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xlVvNIutlYN30+ocPbGbZ8A0dNcQj1OerTiICHhBvjk=;
 b=D3r1kSJ/qfoAnEwmLpdJEU8Lxs5h/OZuhrmjnEHQJeS6d1Y3K5oEJS94uTVKZmBxCdrl6wq/Zm+OMta7QhRoY+/4Q83QqtNMpLR+A2q4gnhF4Ti4025sGoCWdAsiX2XR3EI2nX4Y7k0zGrcvLxddCCm1c7BAU8JBaJXpC9CoIXXyuSjtmsksG7jrVcH668yjnV20baHXFJ5qrmhhwdlUJ8rHst4U1IM5XF2uH6+Np5GNAyH8fxNnfx/dBJD55Z3lMfLh+afaYrKaRrRg2f1rRN34mnNZxtup4eVzFwDsJO+I8svh5MBi4AbFs+bShsc/wslCFiDyUulz3N0pIJwkfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xlVvNIutlYN30+ocPbGbZ8A0dNcQj1OerTiICHhBvjk=;
 b=EKCd2TYoG6XCTIZGdreE8Nj2jnoWh9KNrBErRyeZtVuKpK8BDIe1FvrfgxhR0I0R00Xy0j0aKzRoyQHcVBCOU3CvRU2GVeUvzdHmIbY3gcJw1+pLsYFOSpMakjcKGm7UNKQNpFOdk8GBUhtEvj9T0cCbZrJPr92LnNDwDMTBeyxnrSMCgwxv26zBK2tZHoAD9ySItQSv2L/45gso4iwKQ100YEL8EUxUmgNWGkFtF3CqGNQhfJAxNQGNQcPgJz0JA1O1wWCK0oDS5taIbNJSx9Kcn4JH7aavq0S04//Nyz0sxqFlpGxkUOhuNQe3yDRURvheNrpp4UGgXdrxxWAs0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB5806.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 14:13:33 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:13:32 +0000
Message-ID: <0e252ef5-d181-4400-8be3-f4af5ccd7fbd@siemens.com>
Date: Wed, 16 Dec 2026 15:13:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][RFC][PATCH] Kconfig: Exclude security image from
 buster and bullseye builds
To: kumar.dinesh.h95@mail.toshiba
CC: shivanand.kunijadar.v45@mail.toshiba, kazuhiro.hayashi.f74@mail.toshiba,
 cip-dev@lists.cip-project.org
References: <95b21354-93ee-4c8e-8825-3b5e9e95923a@siemens.com>
 <OSZPR01MB8515FF1D3DDDEA9E345CCEEAAE5E2@OSZPR01MB8515.jpnprd01.prod.outlook.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <OSZPR01MB8515FF1D3DDDEA9E345CCEEAAE5E2@OSZPR01MB8515.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: MN0P222CA0022.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:531::29) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB5806:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7e7fab4d-ab94-4de2-84b6-4a9162897a53
request-id: f21279c3-17ca-41cc-f16b-08df5b7ec456
X-MS-Office365-Filtering-Correlation-Id: f21279c3-17ca-41cc-f16b-08df5b7ec456
X-LD-Processed: 38ae3bcd-9579-4fd4-adda-b42e1495d55a,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|6133799003|55112099003|18002099003|22082099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261022115727099003|261021135927099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: q60l7lXEEtW9QqnETCCqSM2RLHWhzvMI8yi9/U0iIKzv4sVq08srEoLWHL3qCxfpRsw8jZX+8og5+NE/5h2Ua1NeTTYfdq7xcUCI/16jjf23o24jqtLJgRQ007pzijpkU4DdQtXct8i9BTtRG5Z4SKKuKX5LTvCeJ3TEp8DKGVOQOwmFDuAQ46YyzWBnynvR/zoyIxGowxvs1yCwyBbjLXX5BRU7ueghg0m60frNVKe1WNoaU1UOCQR9GoRcILkneDtlkO1oEvYZ4aDWhUNOSBvdfEQg7KMas0oFLxMLfRapClQCUaZWqTdiD4Y5bxjjCR43JV1/Y8+HUORnLHRVUgGfM76DVkXf4zVFr3cIcPl+JlLuiJDujO2sessFvA6WKiWWwjDbAJ8k1SRtzzFrYsLRNq6KnjrT2PJ0HdBdgVtx6eiY/5zxAeWAsNi7q0mapWkuh8ZerdZMT6QLKId1ZvVJa6NsINgchfaSk9ysryBwTnsx9h0DAcPvLSePLfh2NwkjP8JVBBRcvwyUwHtvJCD1abqlM6dvary1I1+qvziqzkH/3qvkw1Kt5XKx5SigZ4FG8J6u7uyaF2p4m7HcCwPajEqmN9xLD+LyS28rYrtsVrBnTBQZMeNP8KrX6VkUzED912jQ6btaJonRk0b5rwlmwmQuW10h8qJeBLbEuq8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(55112099003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022115727099003)(261021135927099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aUtzS0x0QTJwTGdkcGpib1RYaFI1WTBnVlYrbWdyYndIMlNvWjB3SGVGc1FJ?=
 =?utf-8?B?REFURCtCMDV2c08rZHJxWnQ4c1JSbys1NlFQb2VLYlVxcjVzMWVxdlFwNmFT?=
 =?utf-8?B?WnRWNEl3U0VXN3lBc0VRWXkwbTgydzAyZkFnZmNIc1h0UTZwRHRDeisrQmFs?=
 =?utf-8?B?RWltbHdRSVBQTi9pZTM2UDVLVnBlaFhEZzdCK29EVUsxWWZuUjZlUTY2MERm?=
 =?utf-8?B?WjdvSWNETi8zRjU2RTNsNG52YVErYm9ycE1sT3NKMUZrUjVUcFEzNUd6T2lX?=
 =?utf-8?B?aHB2L0R5TXBxdVpYaUgrcWNtcFhaNGtaT2JLK1FRUXVqSndFcnVnbFN3UTdT?=
 =?utf-8?B?ZkZiT2VNRUtqZ005bGVqa0VQZmhxNXZBRW9oQWp4NGRMUDhiZkxscWRsL3dZ?=
 =?utf-8?B?a3Jzd0xUNHlESVVFOGFNZkxlV1MyUjJQeGpNUzg5dHE0SHRrc1pXcXhPNXYx?=
 =?utf-8?B?ZnI4WkdtVWNUSEdrRTNXa0xYdGEzbkpiRGhsOTl2MjFmMkdBL1RSR2lIemV6?=
 =?utf-8?B?YjRmT3dpUUhjM2dFd3pxUlZSSGNONTFhWmh4elBRMDZvbm9BYVd0aEEvQURN?=
 =?utf-8?B?eFNVNmdWeUNXMjZZcmdUd2o2SGVUN3JiS2haZ092dTdPbjBHVW9VdGxFcHhT?=
 =?utf-8?B?TVVUL2FQSEs1SG9BMlNDQ2EzUE52OXlhTjRWWS9Dd3lzbEZSRUMxdWZ4cTdK?=
 =?utf-8?B?WW9DcGtjKzVVYVdMV05NSnh4Tld1Z1I0RGVtOXpaUWZJUVYxUVZCWGRDWHcw?=
 =?utf-8?B?NlEzOVpPN1ROR2tYQUFDdjQxMmhoOHk4SEU2R0p0WTA0STFhMDBkQURrT1Zj?=
 =?utf-8?B?T0Y3aGxyb1ZnbzhVTmVrZEQvSnNZU3RpRlhSdUNHeUx0S1M0RTdNM0czVXdS?=
 =?utf-8?B?dGdQcUFwcHFLaGovUnRobmRNT1ZLRHFabVVyUFJzc0FwRmt2M0UyUzB6YTgy?=
 =?utf-8?B?ZjBVdUdNeTBEZ0pOOGJvYi9aMUdVcnN6TmFRRE5Dd1hnenhWWE4wTTZzKzBq?=
 =?utf-8?B?ZUlKR2gyTXdMamcvRm84T2Q2cWhKRlBlRi8wZ25PcXhCdkMvT3dPT1JPa0hF?=
 =?utf-8?B?K3U0dklqVXBjTXJMRklNZjYvdUVGdVVvR05seDJiKzJOWFlvejM2WTZOc2lW?=
 =?utf-8?B?YTZnNTJqdHhYUHpBSzl0aGZ0NVphMkk2M1JkSXkxWXVoWG5Idi8zU29Uem1z?=
 =?utf-8?B?M3RKWjhnbithOEt6QmllMldsYXNvUnk0aUF6blI1OXo5dE11UThlWEhaZmtm?=
 =?utf-8?B?THRFY0dTSEpwRE1hd1dGYlJuSzdYanpXQ1NlQ2JLMVAzK1BmN2FPQU9LMXJI?=
 =?utf-8?B?UkVuZy8yK2NKNE53L3VXeUl3QWh4b0U1R3RCcmZFWVMveENaTFNuYXpkempv?=
 =?utf-8?B?ekFlQnJIUnNkemtnUEw5S3BiUEN1SmVVb1NDTHhtL0tadGY3elhDSC9LSS9i?=
 =?utf-8?B?eDdzTGxuOHJxbitwb1lldkJwQnQ1ZG9aRzJGQTg4bW9vUzZDWDRIajNYd0ZB?=
 =?utf-8?B?ZWxYQkhZSHQ2QVljZlMvaGYvTWlQM3pWSWRSSXM4WmlWOHNmcHNXa2JDeFZO?=
 =?utf-8?B?bGluekdqZnJuSGVOTEV4eGpRTzA0Q1M4YjRUM2tWdDRXUTFENFRzVzNqazds?=
 =?utf-8?B?R3FCTyt2MVZkU2FrRjlhWkZHb21RanI5UUFVckRhQVZId3dXQTVFVlU1aUxL?=
 =?utf-8?B?V2hOUVd1bHRmZ0tJS25Xd2MrK2ZoRzY3SkFMWmNYTzBQaStQY0ZYMlMxWGc2?=
 =?utf-8?B?VzBEekZzdmR2SUV0RWxZYkNnYlFPWURVSmJoVUc5OVlBbEgzV0VTUWZwVVg3?=
 =?utf-8?B?c0VETHcyU0Z5OUdSRnBMck5ycWh3QksySjFrbTJtbDduUGVDMXFKeE5sUUQ1?=
 =?utf-8?B?SVlKbVFOM3FYVTl3ekN2SnlZYjBWS05EdVJPSW52cklqV05tb1llT2pyRUdJ?=
 =?utf-8?B?a3puZ3NWd0duUjZkWnM1MWZTV2xGRk8ycXk0L3QwNUVPY1BGNFd4b1lTUkJQ?=
 =?utf-8?B?eEJ1VHlTeFlhcUVNWmNwMkswcmdwM211NkdpQXZNSTk3WmQrdUk5WExma0lC?=
 =?utf-8?B?dUt6TFhRV1Mvbk9oM0J0aVA0cUF6RXpQU3FvZnJqTHpoTlpNSzVIZjVqWWt3?=
 =?utf-8?B?d0NXaTBLSVlxOW44VWNQdmFJUEJqL2pBWDhOZUxPNVc3OEo0a1J5RTRyUVZ3?=
 =?utf-8?B?eFZoK3ZzNXQ0c3ZUMjdkYktJd1ZPMHRSU2VDN1g4eER1dHVtdldjVXR1SmJN?=
 =?utf-8?B?a0NaUEZGNmthVk5XZVhsaWllb09WSnRXQzU1UXNVL2NveDRYZjcvQzN3UEhV?=
 =?utf-8?B?M09mdTY5SG91VlVWY3pzWFovMTlaNTg1L2I1RXQ5RkY0b2dBcGx6dz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f21279c3-17ca-41cc-f16b-08df5b7ec456
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:13:32.9458
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cAqyHbB0Pd5EX95HkACjX+b3tflG/3WWC/UI+CH5m/BtCTZsGDcTbsSEWqG1VdviDa9d+rrqtTZ+MoDOd61xfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB5806
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 14:13:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25424

On 16.12.26 14:49, kumar.dinesh.h95@mail.toshiba wrote:
> Hi All,
>=20
> I agree to apply this change and drop further supporting security image f=
or older versions of Debian before Bookworm.
> SWG also plans to only support bookworm and latest stable Debian version =
for IEC-62443 compliance artefacts.
>=20
> Thanks @Jan Kiszka for posting the patch.

Thanks for confirming - then my patch becomes official now.

Jan

>=20
> Regards,
> Dinesh Kumar
>=20
> -----Original Message-----
> From: Jan Kiszka <jan.kiszka@siemens.com>=20
> Sent: Tuesday, December 15, 2026 7:20 PM
> To: cip-dev <cip-dev@lists.cip-project.org>
> Cc: kunijadar shivanand(=EF=BC=B4=EF=BC=B3=EF=BC=A9=EF=BC=B0 DITC_DIT-OST=
) <shivanand.kunijadar.v45@mail.toshiba>; dinesh kumar(=EF=BC=B4=EF=BC=B3=
=EF=BC=A9=EF=BC=B0 DITC_DIT-OST) <kumar.dinesh.h95@mail.toshiba>; hayashi k=
azuhiro(=E6=9E=97 =E5=92=8C=E5=AE=8F =E2=96=A1=EF=BC=A4=EF=BC=A9=EF=BC=B4=
=EF=BC=A3=E2=97=8B=EF=BC=A3=EF=BC=B0=EF=BC=B4) <kazuhiro.hayashi.f74@mail.t=
oshiba>
> Subject: [isar-cip-core][RFC][PATCH] Kconfig: Exclude security image from=
 buster and bullseye builds
>=20
> From: Jan Kiszka <jan.kiszka@siemens.com>
>=20
> There are upcoming patches that rely on features only present in bookworm=
 forward, plus we are not testing or even qualifying older Debian versions =
with this configuration. Selecting secure boot or disk encryption is not af=
fected by this, just the security image integration.
>=20
> Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ---
>=20
> This is just technical encoding of what we were discussing in the TSC cal=
l. Could be augmented by checks in the security-customization recipe, that'=
s why it's also RFC.
>=20
>  Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Kconfig b/Kconfig
> index 163813b9..be7a783a 100644
> --- a/Kconfig
> +++ b/Kconfig
> @@ -287,6 +287,7 @@ config IMAGE_SECURITY
>  	select IMAGE_SECURE_BOOT
>  	select IMAGE_DATA_ENCRYPTION
>  	depends on HAS_SWUPDATE && HAS_SECURE_BOOT && HAS_DISK_ENCRYPTION
> +	depends on !DEBIAN_BULLSEYE && !DEBIAN_BUSTER
>  	help
>  	  This enables security, encryption, secureboot and swupdate for IEC 62=
443-4-2.
> =20
> --
> 2.47.3

--=20
Siemens AG, Foundational Technologies
Linux Expert Center
