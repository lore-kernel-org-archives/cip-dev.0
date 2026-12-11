Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.2])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9468.1796987439348335908
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 03:10:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=QFQ2sVRS;
 spf=pass (domain: siemens.com, ip: 52.101.66.2, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dz6SotCAPPEUBXtejbdUs9gTtPX7JnU5Nf9a/btaP4SKzZWF47CBK4CvCrkDgFO/KxTWngYTV5u7rTnjSwXCa4lUmLg82MdXEXXUPNoKq38dQqoI5GMRhElgo8AzOYRGHKgRjVTLlxEYDh3Onmzb9whtxaTFjlyDw+aS5fkPwAhgsC8qFbrv5ajpXej7IT9nzDHcza5/kf069sJutyrhJQoeIsQi2RgDDjwxyveSGeibQ06sYzvjcI++VA+Y33DIWzQdC9a97FGJHWh4VBmSL9fuJ8EG4KBqWEAP7PvZqJu+oJj8s4LUUgIAnozExdQboyYf5hdsegRZjruQQ30avA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hhwNck4sxV95huEfungGyn6LuBgQh3se26Urj325+tA=;
 b=rdNSbZ/uZx78zErB8+pR79d51QueHJ8sKslIcX2jR1o7Mh65w6RWSEXbiXTKY094CUYT1nw5MM25U1rxGeV7/PGMBYNV9F7pM7R6n5GtuQbDXkqF5/i8+I0WcsAFpvXEvqQg/v/WCPLD7O6yyNb463DlmM7MUfZbTArUDZq4gTiJBOKXsHarePrBvXOQi7f12T5+VUX2aTqpaslUQxoKOT3q22AKF8QiTvR0uuoTt/Hr692N8edlCxpIy+hs4C8SMrnNUK8XEJrJYyX/fh4C0H88nKI2lsUZR6pCAp9YPj4vXiOopKxYWgMqIy3a0GvqFG2/3E3l+OfpV19Jjgb8hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hhwNck4sxV95huEfungGyn6LuBgQh3se26Urj325+tA=;
 b=QFQ2sVRS5RFc74nUWEPARTvHugLyNkmvW7BD/n8HLcpbUlw8AM/SYftb6Wpv3MS8wVtRMRXBHhe4LhCEAiTEdoSSs0+skZwLO1orenvMRmEaplPzxn34M8RNT4Kgd5lRpQvd3Z201p49dl/XQwAn+RT+al630HCr88OZUYsASPavrLgL1LkbLae5yX9c864fVfpJx0uKTi8lk+2ZRWL0g2EdlpfpXZ18unCo5mZQ21qri6E4GEvBJ2bSnARSjucCWgcD/nY8QxjQMRUFM6BO1b7FkIfS/B2hW+qy1rf9/xI8gX2nOKy54lgjMixB5FBu27q/BjqpJ0E1zKe3Z1L7+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS1PR10MB5673.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 11:10:35 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:10:35 +0000
Message-ID: <714f7a79-facd-4967-921d-11a45d163869@siemens.com>
Date: Fri, 11 Dec 2026 12:10:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [isar-cip-core][RFC][PATCH] security-customizations:
 Fix CR 2.6 remote session idle termination
To: "Singh, Gourav (FT FDS CES LX PBU 2)" <gouravsingh@siemens.com>,
 "shivanand.kunijadar.v45@mail.toshiba"
 <shivanand.kunijadar.v45@mail.toshiba>,
 "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
 "adithya.balakumar.f33@mail.toshiba" <adithya.balakumar.f33@mail.toshiba>
References: <20261210125807.350053-1-gouravsingh@siemens.com>
 <4b955d74-fb00-4715-87b8-30ceb801c2b0@siemens.com>
 <99bf3fc4-384e-45ee-8de8-10a06eb5f71d@siemens.com>
 <TYWPR01MB11063837CC53B6E7D2D11CB53C5532@TYWPR01MB11063.jpnprd01.prod.outlook.com>
 <KL1PR0601MB4697FF1CBF5AF99BEEF1FC02BC532@KL1PR0601MB4697.apcprd06.prod.outlook.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <KL1PR0601MB4697FF1CBF5AF99BEEF1FC02BC532@KL1PR0601MB4697.apcprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR3P281CA0100.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a1::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS1PR10MB5673:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7bb0e7ab-52b3-4608-908d-00bcc41a3f36
request-id: b47c132b-7cef-4502-b85b-08df57776166
X-MS-Office365-Filtering-Correlation-Id: b47c132b-7cef-4502-b85b-08df57776166
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|4133799003|3023799007|261021123027099003|55112099003|18002099003|261102123227099003|22082099003|261026140227099003|56012099006|261022075727099003|261022105027099003|261102130727099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Y7CStcQLIQqqOwciKoriDAPzrMHtGMC8XUyKBOSrmXTu5nidvF1tY22UxuDRLn+/Nyr7aAG+IlxOWLAGPmch9NACsZn9PRyl9YtScI+2TUBROnmOQmg/2lVL42rSkWgzm4NAXTAPFVOp2FAHy19LuSKN2KBIu3K8LIVR186oRfT1If178rrpeUWDxyM3vqMlCjwyeXSl9SwjSZWnPOWWYSqa7Et1pm6ZzKeNXrir8hviWpw6FkuwWggqMuV/aU5qgRP5ff3uK8vwPgTaWOFYmvPYqI/MnYLUfK/aco4PcbN0B3fsmQCmPtHnWCFz4rEtKRLNxU3f5UBbWfzAKataSyawdj7LSn3jhP3eCoiKLrMDZGDC1T3ASgLNyX2v1TZ2iRuVLRuQ5W2aU+1eb8cZIowgovN1SnehkdNkBVAulfaOqDtRndryhAeLXbVLupLmxDR6gnhlQHFjCQBzKvQ3UFlmPGMoCw1JB3Chso+K66csZ1BgiZq6OZTNTynAa7FW+yDytQx8ehHBDREIqFVt34Ml4cPXoJMh+mJ+AdE9UPmeOScoS3O1CccRMhQdp/AqDQ6FMN1JV6eTAEa//UaMEv4iAMWHhQ5ufTdgX5yGivWBN1nwo1E8m+Syyp+QaAh2
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(4133799003)(3023799007)(261021123027099003)(55112099003)(18002099003)(261102123227099003)(22082099003)(261026140227099003)(56012099006)(261022075727099003)(261022105027099003)(261102130727099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vc2Gdn6OObKt3GWkHs2i4PL/ht9G3RwHUJs67wOlyvlqEsBHyxgopdk0FZKp?=
 =?us-ascii?Q?B/gEP/QEw9l8mrjIotovmCaRVf+V9L/irDvAEtFCVwlttoXnli3J1XKv492V?=
 =?us-ascii?Q?J4v4YZ/Fw1t0ARK8iO5LKcgfgoo8NXZezo8l9dpr1RVCXxKK6CKXu4VBc0YO?=
 =?us-ascii?Q?CqUGNZ8SUyT7jttGfNzgmTH6X1idXMd85rDsM+JJpIemqsTTL+einTUW/8tb?=
 =?us-ascii?Q?z8sJJ5jZgA53XH5NSPHQrL1grKlz79iCeaumLZMjbgBmbBIM2DuLrpbPbpff?=
 =?us-ascii?Q?IR3rsz5DmrHQZC300oMBSmS7GCJ/ej0FD5IzvtXx3spNp2Sb7/E3XTD94IXQ?=
 =?us-ascii?Q?qp56Pk9d/onKwSdDZiDDpy7kFb36gQguebY8wB/VVHT75lH2B7Fw9kAOUNnk?=
 =?us-ascii?Q?LM5jlTfWxz1nbiZuz5ooJXdpI9CyCpWA94WSP5kQhTsBTBuZKMmihyM9CLyp?=
 =?us-ascii?Q?HokgZcjPVyhJ5p7erXoqnNRiv7uWdDE6erKdVFM07OfiHYnevWmcQvT197q6?=
 =?us-ascii?Q?tKtiN3anK/0GJjtxiJ3wBPomx5eYSml5FXRfcxRCilJA/0wRVEF3y8O4FvSI?=
 =?us-ascii?Q?rMm0S9o6Au2Wto0sa2mqGvtZlbyoRrCKGTepZUCuDHA6J4foHh+6Qe3bQDkN?=
 =?us-ascii?Q?tfzMZE8Szqm4OUPMf6pwQBBz9oICQaUOpnMZGgY9/DHafSN0oGJYDG2Awpd7?=
 =?us-ascii?Q?CyrVBM3UifrDtZ5alCAhmfB5Aaf84Cym2RuKSV4XlqOJK85z02C/0yhaPDXI?=
 =?us-ascii?Q?pDo9qiWyfO+9NrUyZt9f2/X18UiDHt0ZLs7YuryiZn9Qlpdn9jWDGoWr20l0?=
 =?us-ascii?Q?wG/u6JstszpyIA6xVpeYFRMBLGTJohwt6iIApGhFO8zqTiSxSHlLJjnyWFKW?=
 =?us-ascii?Q?U67fsHZVFgXvSfW3v0MJBWB3PXjjfgxvvHRI5E9kEFlQJZSMNBAvYq3PtV5J?=
 =?us-ascii?Q?ja6BRYWoiAmRYaDDiH2w7TeEaPlnSKhbPBMdZTThB4f3f6+8h/p/rVImYASE?=
 =?us-ascii?Q?s1LbI8S0PC/t31QYnz+gGwtAnrUfixS4Opr7tLmJL3ywM+LEp2IVq5xI3s3/?=
 =?us-ascii?Q?uGY5CgYHGaug21n6d1Kv6Y6CiCpkMfBmRfGTNbDwcNP87jMawtvFPYlqc6YC?=
 =?us-ascii?Q?BBAShfCOv79zX6Erzu4rQTJbb7Y4YWrnXtnmCsGTgvSnF+/yMEYg960jvMVh?=
 =?us-ascii?Q?hHg3Mu8s9kwvCO0XbKvZMl2y2NgWmFmwm+hlZkcwOBEYAkWmSzL8XyY+w8Ca?=
 =?us-ascii?Q?FHIdf6QLF/xqbt7H2ZImho+lcX/OwqSKYuHoL1Aqz3uFe7hUHbiDISSKc7g6?=
 =?us-ascii?Q?2gQz31p9yvpQQx9m9e3CP8ijO6Y5ObPcvpvRuS+d6hHwZubWWgxRtZunOsd5?=
 =?us-ascii?Q?++RS38awn9ZacxUVwqmq3hENYsPAHvrIHx4Y+vikZXDWDVMS15155VyhinoQ?=
 =?us-ascii?Q?6BWLsJk2V5CJqSEjZ5ia8YVku2dUdf1iwAfeSwHZF0lauuUPmKr+deguY0f3?=
 =?us-ascii?Q?5E290tzNpj1vnQ1hGZ+fw05c6qrEK9iXKWfraqcCq1p5MH7ocVINzO3QHSR+?=
 =?us-ascii?Q?D86/px7VTyKm9p1PoeETZO7SUqPY1N+P7JWFRaIS7XRFCdp2yB7KkyPj9vP8?=
 =?us-ascii?Q?QDQp9oaNzRYIqszl/+XvBZwBwoIS/0h5ztnfaIcWFL/LpPojUi60cA+BfWWL?=
 =?us-ascii?Q?YDpTdqVOwe455Y5ISts2kbzXsvVBJpNMsC+HraNR4PWhM2RqHzCnbSCZJEaV?=
 =?us-ascii?Q?XHffPcdq4w=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b47c132b-7cef-4502-b85b-08df57776166
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:10:35.7926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /9DrF/tj15wpBkuUjKpnK1C/MM7Jw22H2G/28VJExFkx0hz3aqnLLPcBzEaSli3HrzblH6UhulafCyLtIJujxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5673
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 11:10:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25355

On 11.12.26 12:05, Singh, Gourav (FT FDS CES LX PBU 2) wrote:
> Hi Jan,
>=20
> Yes, TMOUT is Bash-specific and is ignored by Dash.
>=20
> When investigating shell-independent alternatives:
> - OpenSSH 9.2 introduced `ChannelTimeout`, which terminates idle session
>   channels at the SSH protocol layer regardless of the shell. I tested
>   `ChannelTimeout session:shell=3D...` on Trixie and confirmed it works a=
s
>   expected; Bookworm also supports it [1].

This sound like what we want - provided we keep ssh in scope (it's
irrelevant for IoT devices).

> - However, Buster (OpenSSH 7.9) and Bullseye (OpenSSH 8.4) do not have
>   `ChannelTimeout`. Furthermore, `ClientAlive*` options do not detect idl=
e
>   users on Bullseye and newer due to the behavior change in OpenSSH 8.2 [=
2][3].

Legacy releases are out of scope. For timing reason, the certification
was done against bookworm, but we should focus trixie+ now.

Jan

>=20
> [1] https://manpages.debian.org/bookworm/openssh-server/sshd_config.5.en.=
html
> [2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/issue=
s/1
> [3] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1000621
>=20
>=20
> Hi Shivanand,
>=20
> Thanks for the suggestion. Moving the `ClientAlive*` settings into
> `ssh-hardening.conf` makes complete sense, as they serve dead-peer
> detection rather than idle user termination. I will include this in v2.
>=20
> Regarding test suite execution time: I tested `TC_CR2.6_1` with `TMOUT`
> set to readonly. The test case sets `TMOUT=3D5` in the test user's
> environment during initialization and passed in ~5.3 seconds:
>=20
>   # time -p ./runTest.sh run
>   runTest: TC_CR2.6_1: Remote session termination
>   INFO: User can access the remote session
>   INFO: Remote session is closed by host, after timeout
>   INFO: PASS
>   real 5.30
>   user 0.04
>   sys 0.03
>=20
> So, the test suite already manages its own short timeout without waiting
> for the 5-minute system default.
>=20
> Best Regards,
> Gourav
>=20
> -----Original Message-----
> From: shivanand.kunijadar.v45@mail.toshiba <shivanand.kunijadar.v45@mail.=
toshiba>
> Sent: 11 December 2026 12:35
> To: Kiszka, Jan (FT RPD CPC) <jan.kiszka@siemens.com>; Singh, Gourav (FT =
FDS CES LX PBU 2) <gouravsingh@siemens.com>; cip-dev@lists.cip-project.org;=
 adithya.balakumar.f33@mail.toshiba
> Subject: RE: [cip-dev] [isar-cip-core][RFC][PATCH] security-customization=
s: Fix CR 2.6 remote session idle termination
>=20
> [You don't often get email from shivanand.kunijadar.v45@mail.toshiba. Lea=
rn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>=20
> Hi Gourav,
>=20
> Thanks, I understand that setting the TMOUT satisfies the IEC CR 2.6 requ=
irement.
> As you mentioned it is already considered in the IEC test suite.
>=20
> Also, with TMOUT now read-only, we should explore how to temporarily redu=
ce the timeout during testing to avoid the five-minute wait.
>=20
> Regarding the other SSH settings, I would suggest keeping them as it serv=
es different purpose, which helps to detect unresponsive SSH clients. There=
 is a ssh hardening config file[1] so we can move these settings under that=
 file. What do you think?
>=20
> [1] https://gitlab.com/cip-project/cip-core/isar-cip-core/-/blob/master/r=
ecipes-core/security-customizations/files/ssh-hardening.conf?ref_type=3Dhea=
ds
>=20
> Thanks & Regards
> Shivanand K
>=20
> -----Original Message-----
> From: Jan Kiszka via cip-dev <jan.kiszka=3Dsiemens.com@lists.cip-project.=
org>
> Sent: Friday, December 11, 2026 12:14 PM
> To: Gourav Singh <gouravsingh@siemens.com>; cip-dev@lists.cip-project.org=
; balakumar adithya(=EF=BC=B4=EF=BC=B3=EF=BC=A9=EF=BC=B0 =EF=BC=A4=EF=BC=A9=
=EF=BC=B4=EF=BC=A3=EF=BC=BF=EF=BC=A4=EF=BC=A9=EF=BC=B4-=EF=BC=AF=EF=BC=B3=
=EF=BC=B4) <adithya.balakumar.f33@mail.toshiba>
> Subject: Re: [cip-dev] [isar-cip-core][RFC][PATCH] security-customization=
s: Fix CR 2.6 remote session idle termination
>=20
> [repost, correcting Adithya's email]
>=20
> On 10.12.26 14:09, Jan Kiszka wrote:
>> On 10.12.26 13:58, Gourav Singh wrote:
>>> OpenSSH ClientAlive probes detect unresponsive network peers rather
>>> than idle users at the terminal prompt [1]. Consequently, the
>>> existing ClientAlive configuration fails to terminate idle SSH
>>> sessions when the client host remains connected, leaving IEC 62443-4-2 =
CR 2.6 unsatisfied.
>>>
>>> Fix this by replacing the sshd ClientAlive configuration with an
>>> /etc/profile.d/ script that sets and exports a readonly TMOUT for
>>> interactive SSH sessions. This aligns with the CIP security test
>>> suite expectations [2].
>>>
>>> [1]
>>> https://bug/
>>> zilla.mindrot.org%2Fshow_bug.cgi%3Fid%3D2627%23c4&data=3D05%7C02%7Cgour
>>> avsingh%40siemens.com%7C2b53b8946d32486afbcf08df5755285d%7C38ae3bcd95
>>> 794fd4addab42e1495d55a%7C1%7C0%7C639325695461109474%7CUnknown%7CTWFpb
>>> GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIk
>>> FOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DWDdTDQsgvtGicsj3n%2
>>> F5scOxsDsB6H%2BVTlgeZMypu7nY%3D&reserved=3D0
>>> [2]
>>> https://git/
>>> lab.com%2Fcip-project%2Fcip-testing%2Fcip-security-tests%2F-%2Fcommi&
>>> data=3D05%7C02%7Cgouravsingh%40siemens.com%7C2b53b8946d32486afbcf08df57
>>> 55285d%7C38ae3bcd95794fd4addab42e1495d55a%7C1%7C0%7C63932569546113343
>>> 3%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCI
>>> sIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3D
>>> OpuDEPDydCljIZD26xfaVZlRY8k26EunOkDHVvMbMNo%3D&reserved=3D0
>>> t/13a574222450323951c4ead8b02bc8f3d4b231f4
>>>
>>> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
>>> ---
>>>  .../files/ssh-remote-session-term.conf                |  8 --------
>>>  .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
>>>  .../security-customizations.bb                        |  6 +++---
>>>  3 files changed, 14 insertions(+), 11 deletions(-)  delete mode
>>> 100644
>>> recipes-core/security-customizations/files/ssh-remote-session-term.co
>>> nf  create mode 100644
>>> recipes-core/security-customizations/files/ssh-remote-session-term.sh
>>>
>>> diff --git
>>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>>> conf
>>> b/recipes-core/security-customizations/files/ssh-remote-session-term.
>>> conf
>>> deleted file mode 100644
>>> index 171ea9b..0000000
>>> ---
>>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>>> conf
>>> +++ /dev/null
>>> @@ -1,8 +0,0 @@
>>> -#
>>> -# SPDX-License-Identifier: MIT
>>> -#
>>> -# CR2.6: Remote session termination
>>> -# Terminate remote session after inactive time period
>>> -
>>> -ClientAliveInterval 120
>>> -ClientAliveCountMax 0
>>> diff --git
>>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>>> sh
>>> b/recipes-core/security-customizations/files/ssh-remote-session-term.
>>> sh
>>> new file mode 100644
>>> index 0000000..566f237
>>> --- /dev/null
>>> +++ b/recipes-core/security-customizations/files/ssh-remote-session-t
>>> +++ erm.sh
>>> @@ -0,0 +1,11 @@
>>> +#
>>> +# SPDX-License-Identifier: MIT
>>> +#
>>> +# CR2.6: Remote session termination
>>> +# Terminate idle interactive SSH sessions after inactive period.
>>> +
>>> +if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then
>>
>> This is limiting to bash sessions, right? TMOUT is bash-only? Then
>> what do we do for dash shells?
>>
>>> +    TMOUT=3D"${TMOUT:-300}"
>>> +    readonly TMOUT
>>> +    export TMOUT
>>> +fi
>>> diff --git
>>> a/recipes-core/security-customizations/security-customizations.bb
>>> b/recipes-core/security-customizations/security-customizations.bb
>>> index e5855a4..68c06a4 100644
>>> --- a/recipes-core/security-customizations/security-customizations.bb
>>> +++ b/recipes-core/security-customizations/security-customizations.bb
>>> @@ -16,7 +16,7 @@ MAINTAINER =3D "cip-dev <cip-dev@lists.cip-project.or=
g>"
>>>  DESCRIPTION =3D "CIP Security configuration for IEC62443-4-2 evaluatio=
n"
>>>
>>>  SRC_URI =3D "file://postinst \
>>> -           file://ssh-remote-session-term.conf \
>>> +           file://ssh-remote-session-term.sh \
>>>             file://ssh-pam-remote.conf \
>>>             file://ssh-hardening.conf"
>>>
>>> @@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append =3D ", libpam-passwdqc | libpam=
-cracklib"
>>>  # Append systemd PAM package to limit concurrent sessions in Debian
>>> trixie  DEBIAN_DEPENDS:append:trixie =3D ", libpam-systemd"
>>>
>>> -do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/"
>>> +do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profi=
le.d/"
>>>  do_install () {
>>> -    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ss=
h/sshd_config.d/
>>> +    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh
>>> + ${D}/etc/profile.d/
>>>      install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_co=
nfig.d/
>>>      install -m 600 ${WORKDIR}/ssh-hardening.conf
>>> ${D}/etc/ssh/sshd_config.d/  }
>>> --
>>> 2.39.5
>>>
>>
>> Jan
>>
>=20
> --
> Siemens AG, Foundational Technologies
> Linux Expert Center


--=20
Siemens AG, Foundational Technologies
Linux Expert Center
