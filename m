Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.99718.1797341230460129336
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 05:27:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=cm7LA2lF;
 spf=pass (domain: siemens.com, ip: 52.101.70.46, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K0W5BEUiawT0Lh1qgOhyRk2ycJ8XHwMEJDFDrfzkLXSF2+5TN6pFRlXj2bjkHrxQ41uth6jw1nZExId+2deSA+Zw+WIrfPoWkQMAO3SaaWzxBiKuXTsjQQHT90aCydP9yHR5j6S9K8DrJzupugUBAPJfVNv3ulCj+vylwskL6hM+BtHVln5vlSQtMEuiqbnnj2qLgfV2xHJTq6PYwYcksPxyGzKMhmzDK36nWpoDJbP1kC9WfcctbqXLffmYiJROE/jnXJTGvI7K9G21BIwnl0V+/G/e23A9I/mO/xJWJvskv6p8+x7y/BoORwoFj29ZSs1I4kcGupwY9Me+g/Bsig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5BvxaEhrJR/OSX6RVLZPqq7f/l0A1wfBpdYdJVy0wnY=;
 b=XGfBaAt4ZB6xO2VzCJgB2h3lcKX2tvZnnZuydVG3LhJMOiVjbteZBk/BAUEYtdgDTZ6v1czbYQPtt9VndDlJpMgr19w6Z+4G1ElMTUff+NHBA04K5un7f7N1IDm9Tim+JpTttmNj8jHFFoZVNB2o27d/pJtso6BU5YEOj0dYSQodGrStl+MVpPFlE96iB9vRBkNy637a64nTpB45FzFCFtYUrpw+UMOhS1VpikEM4i5VaK/je4QXURk/vqAWh1fQytO+wfYDpkKFAN7s4cu8ex8Fe7A2kPvzfrlC+D6OGM5ddHNlnvqPEGtepKKgs3mfJGhAZ6e2bYpEa9SRjtsIXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5BvxaEhrJR/OSX6RVLZPqq7f/l0A1wfBpdYdJVy0wnY=;
 b=cm7LA2lFn4gc6dvSfYaRTs1s1Ihw+L8v79Zpqh9S7kUxsY3UwGyFsau31pG1RU6bLdFUfLEqVdhvtrDXbILXYUrKj2c/lXhqSFykMElpgSg38vICOTIYzM+JzdU62r8XIbqL7r7nbsBxrd44UzoizvejAYu5shItDV7qYtG2tFabOT5zRtLW4nLIePtT6axPMRpeYoWKIGPcd2sCvJd/CiPPZIMRhd3uKgfBDkkI3LL5U+R2gNk9rCuME43jmrJ1SIV4HQuyd2NQi5OJbax+Pp/xNZBpgYO2g8LNfVblV0Q6Kp73H4PK/CmFHX0Kf1nSJ/ek0ftdUJxs49JZMzl6yA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7465.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 13:26:57 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 13:26:52 +0000
Message-ID: <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com>
Date: Tue, 15 Dec 2026 14:24:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
To: Ryota Kinukawa <pojiro.jp@gmail.com>, cip-dev@lists.cip-project.org,
 Pavel Machek <pavel@nabladev.com>,
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: Florian Bezdeka <florian.bezdeka@siemens.com>
References: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: VI0P190CA0022.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:800:29c::33) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7465:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8ab314c4-4268-48c3-a999-9b3fac6473a0
request-id: f05aad19-9e30-43cb-a2af-08df5aaf1478
X-MS-Office365-Filtering-Correlation-Id: f05aad19-9e30-43cb-a2af-08df5aaf1478
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|13003099007|55112099003|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: MqhCa3xRpEQSiWn0MpKTykTCg5xf+XQR9+/OkY0O+t7LPKriFiYVojqYlYk2wA5JzMQZ5/rzOTjJRnPyyGPeb24gdvUHlXKihMopH2HpftDYMAfeMCO8tuIdhslIPTTQs+c699c0eo23j2eX8SetRQgcKyRD4Uhr77vqLCqp5i2eTunUnxohMAAuu2HeIMAct05cVCv8k9acgzY2s0X0cGYTnc3OG3tPGai/ETFFvcmfdMomN4kRrFLHFQLeKVQ/XLs+Pr8px8DeJ2VUUKsdLB8heR3ego2qUgDwy7AbxySkTLnDNFoPo9U2semOJnYpoc1HbrgtakYqGttNohpJJz/E1jFuC8cpqAhHzhyPbOi7wIV0H+HAEK1GwxeDN2omvSjEwkPvup9OLPx3LP1pwifTlVxXenxndzur9sM+7dqK2Pv0/Fu05etVuMaGmb9Vk5K5c0Z0tzgHOvyWQFtBbKW6E4UE3sNoJNG7Tf+su9hPkG8874eVpKg6L6NOsNvIHAC7ldLzhhunYfAyaL1Yrr2686Dz8qNNLTuciTMdXHhMHbXs3MLj3U7ABSA+Z0MUUIMXxHh/XqJ632KqkdHjaPzmE6N1nDZ42Yh9xSsWZrTptbfgTStsV16819XuHjhJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(13003099007)(55112099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ri5xzc6L7Bx+BtYZfm+NogMvMvH6qeQrDfFh9ae+P/PJ2yYaswtaG/36/5aH?=
 =?us-ascii?Q?QaAnKUweN7AdWGjWlSi7vZ/lNO84PXZZtIbbOTL9Wq3AUbWdgi6Yb9o0/pbx?=
 =?us-ascii?Q?s/cn4X5CQHrephRYWfXH+L6clJNSMIFVz4S1eofhxdblHj8FTpNpVWBjtYJ1?=
 =?us-ascii?Q?yqLm2vb8RXwYFBE2YbSo95+5nDNk+NGh17iClZCmOvscf/F+7X0vUZOBepqu?=
 =?us-ascii?Q?NiDk7nsZt71t/higaEvUPlzDaybLECdCG7xGfTrPxCF2/4F5wQv5Ka4Kr2oK?=
 =?us-ascii?Q?W8DFvOrz5U3cx9E3dNX+NFTmWr01CXbaXki8YVSAMCrIlF5Zs951/CAUNYb6?=
 =?us-ascii?Q?KTwTS0opOt9xqQ9/ISMpV+shsk+HfcuOY1AgIL2I/hUVz2senI6a2bDRLfWy?=
 =?us-ascii?Q?C4N4WtziLl4LvQWrtxE38I57UfAGp2XN3CEHU0fmWgV1D9482cgGn3W2nhrI?=
 =?us-ascii?Q?QdEfAxpaVVr/NuMwTl+hsdmawRJNMDwNmhRlWdkMqGFPenqCTX9q1pE50Wh5?=
 =?us-ascii?Q?8XRBW7k3kzJOF7QVWq+bG5Pqbtwqv3tZ/HQNs8yg4jbOw6NJvXUdvs+Iz/XP?=
 =?us-ascii?Q?U3gaBKE9Rb0aqKhvXMKNtg/t8pOv3hDpSSyeg0ncbCQEtlcnqT8G7UWuHxuT?=
 =?us-ascii?Q?uc0X9rrZyNTYr+Zyxk6dM7/7/LvNP5YIdA3Vr4MJaVTC2ScqYbSvKc6kikGN?=
 =?us-ascii?Q?+KfvIrqSZli53gYdcLkbICYmnph6aynmAQnVEwrUrvEFbJJsze7dX+4dGN6a?=
 =?us-ascii?Q?fhTSD1MWysWnoGUCnNJPp4mSK0i6ANNGl02V5vErDwZObr8Nh7xVUiaz2T70?=
 =?us-ascii?Q?CbRCAzA94Qeis4b9hrp+IFdyH4bhkaK9O2WN4yMZOEsvUVlN581kq1h8nFJz?=
 =?us-ascii?Q?a802imKnN9dMY6wXwNLbs2gGxr2Zqbv2rYhbUv7x1yEc2dJaqTb2r2XBJAFv?=
 =?us-ascii?Q?BnJJ9lfz9ZVC3BohJ4QQbgJO/gyw0CSitpNROekMm232WrpmLxw1U+60cMAI?=
 =?us-ascii?Q?bR4+GkBx/lB5evE/DyQ9mcKy+jtTBK5vnpMUj9ZUocladprifnuwEu+kkiQh?=
 =?us-ascii?Q?bG1YapyqR72bptE0cIMON7e/r5x3LJ/xAOIErM+VYMrFfnaf3LrVrdLcqW65?=
 =?us-ascii?Q?246AmsrFRGkgQPDB2dPqCEwPbGYJ8dR7YLq3BQCR7z9DTwlqTMwtTo22H7Xv?=
 =?us-ascii?Q?/k/Tcb3k9it23VtDAw9Ui/FWPnVmLcXogFGEMe7505b0M704d5TLsJNaE2X2?=
 =?us-ascii?Q?Q55jjK0pFUTh/JDCj71VKzmuJ7jP+6FDS6ITHL/hBta1WSy2BUL8w6YM86fO?=
 =?us-ascii?Q?IApVbigX70qfKLPlQsNhhbjsGAY07uEDQ9jc+VbajGgWSRwzG16rvjYQW0q2?=
 =?us-ascii?Q?UGzQEUB6TGcd9RIDrLrVjjHfFsbIvtMTUkIgvlJS4sgeoCo9M79cCtZ4Zhvs?=
 =?us-ascii?Q?3Ygs3kLquclN70StE/ElonlyklrRT/pBwfwDHW04Rv5Hi7V2l5lJrqSq/xla?=
 =?us-ascii?Q?QNi5aVOtILY+LWPTvE3iAqQL67FQufy7S2f/f9ga2r2yfP/1ekGjto5scJw8?=
 =?us-ascii?Q?fF48GDfIST8VevVWBASR4ZlRqDrJctw2zNGmpiDIKmlIgK189wrX9mlw7/O5?=
 =?us-ascii?Q?tmqO2Nlcgo/9eowZi/YeAW3F+2VvDlef47Mc1/5JNTz1gNYYi2KoPu/uWZbz?=
 =?us-ascii?Q?81648/FicjwbHVxwCxH9kYnsdSrtueTI+1bSfnIIOuYLngeDcjQO+xbfCW58?=
 =?us-ascii?Q?XMgLr1aGxg=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f05aad19-9e30-43cb-a2af-08df5aaf1478
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:26:51.9964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wkZksU8MRtuni1vThoK4c761vQGJgP85FXodgUnOYew55OGJj7GSUPMO2iudHKtX8h45oQJzy13hxIG8hEpfKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7465
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 13:27:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25407

On 15.12.26 13:38, Ryota Kinukawa wrote:
> Thanks for backporting ARM32 PREEMPT_RT support to linux-6.12.y-cip.
>=20
> In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34d4 ("ARM: 9463/1:
> Allow to enable RT", upstream c6e61c06d606) is included, but its
> CVE-2026-90305 fix is still missing:
>=20
> =C2=A0 8a58a41100ea ("ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK=
")
>=20
> Could this commit be backported to linux-6.12.y-cip?
>=20

Thanks for pointing out! Looks like we all missed this.

Nobuhiro, Pavel, do you want the patch on the list, or will you just
pull it for the next 6.12 update?

> Separately, while looking at moving from patch-6.12.x-rt to plain
> linux-6.12.y-cip with PREEMPT_RT: is there any plan to revisit
> backporting the ktimers thread series (49a17639508c and prerequisites)
> to 6.12 / linux-6.12.y-cip [1]? That would also be very helpful for
> PREEMPT_RT users on 6.12.
>=20
> [1] https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/
> <https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/>
>=20

Thanks for proposing. Did you already look into which patches exactly
are needed and how well they apply?

I haven't heard voices yet that asked for it, but then I just realized
that at least some own users I had in mind are on the Debian -rt kernel,
and that one has the patch.

Jan

--=20
Siemens AG, Foundational Technologies
Linux Expert Center
