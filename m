Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.65])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.201.1797353851031574788
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 08:57:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=thxgo9IN;
 spf=pass (domain: siemens.com, ip: 52.101.70.65, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=al6GqTQEToCWMhCsRkeFeliuxhpv9aCtNXJ1qdZavDT22aHCA1cgmklHOLReVGX+SJO22G+4RJG35Rx6cTJAQyVWwwyS7uCIzAnu+x1mnJuNfWCzLj6Pc1XPZDX67+2GpgfXuDEaFJ15JVpGSWoc1iqqX/TSnutfqVHrrOPvQrfYUeCKqlpFbvsmWGlchhgDzsgVzfJjLRklQ06x6uroLkE/ewfAvEzHZvstV+g6P6mjsqj7d01ZSsCn9iGMdr8JZehlVMhPddOfdxNj6duDFjHJrHVFPMS+3V2ZMhBgJfmXAUoDyV+T+nlQeNWWNC3FK2rhuBopF/SI7vOfqpXSYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qu1Enqve+GocPzaq6bL4L/LiwThnJXVOs8EuLll5wxc=;
 b=J6gU/S3hOwG922Jdxzbo9JlidXRP5aZSWfnPjwAmbDpBVZMsyaBZdnLFU1OTkWSHpn0epNaJwg97SWxvF/u3zK9hj6w2IJx+dq1aBmwAesxfxLtNnjrZ8JW6oin8Jhd1x5riZjdo1i0MNC/oSaWInnI3hIp+60QwjR5AcbDDDunhVDMNn0k/vK5uEE2pp91gTw4SIsr1PMf1tzDd/7mSDyRFISsIS2fv2C1QVuBeyDPEMDBaPoXjYavIrGa34knIhensVXsSNihAUgslXq+nzg6p3p6PCk/81/zDqG4y7oRPkCHfiU1c2Vqdbr0QVcz7zXEV6wB+vKA+Dpg4oLcDOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qu1Enqve+GocPzaq6bL4L/LiwThnJXVOs8EuLll5wxc=;
 b=thxgo9IN9jJy/C8BG6veOA35ky7RfOSys1kxkDkeXKXKIJpupt0JEJnaYmNKJls3rc0OVVLwhs3hZQJVzYT7yZOhXp9b5wICmUKPIAka5i8Glp9yXNcxT/tKArxPlA3JM6tacYoSFphUMQuu04De5kI8WkS7D9KWYJL7GXvczC4FOfLXiiv83jY1ronHF0Ognbd7/hbST6UPXtIhy3NFgAIJB+Jg9ptgokITa3LPkGLdN85WFveG+3/CJev4ZEjJLaHsUm9KdzuF1jRo4EKxECNiTMvQS239z/FeMSsFvPb7uexotZ+T9XkmOmmTn9Y0ptUCWhcIa/2wdpvoj0U2ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB8986.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 16:57:26 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 16:57:25 +0000
Message-ID: <8321b638-b490-48da-9e86-a46e4eed9caa@siemens.com>
Date: Tue, 15 Dec 2026 17:57:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
To: Pavel Machek <pavel@nabladev.com>
CC: Ryota Kinukawa <pojiro.jp@gmail.com>, cip-dev@lists.cip-project.org,
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
References: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
 <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com>
 <ayFmZKplzUI9Cvxh@duo.ucw.cz>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <ayFmZKplzUI9Cvxh@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: IA1P220CA0022.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:464::11) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB8986:EE_
X-MS-PublicTrafficType: Email
client-request-id: 373c9aa1-fa58-48a1-ab43-0e534d72487f
request-id: 7ae3e106-be23-4d87-acea-08df5acc7ec1
X-MS-Office365-Filtering-Correlation-Id: 7ae3e106-be23-4d87-acea-08df5acc7ec1
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|56012099006|4143699003|11063799006|6133799003|13003099007|55112099003|22082099003|18002099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7/B/TKYKS/pG/riaiHor8naKvHilEq5cYPYNoq+7gNksBDxSH/gbK1TRw2NCd71qWy2WwXMLjmd/65ydPfnAwFbzT16SI4QZFGH977br2wHR16NHsmxGKH7BqgtGjjp4LX5pJ+xT+A9MbFwreb6AL0yypNVhmUB09flCsJhTq27++3X4MJ6ptY2/wN2oosFdaKc2tDe16tFh5ThAKTE1QtQnUDQ6PT9eQV/6h6zkY+d/2+wZhLZjU4pVnC/Pu6uE0cbfBb/Yyp2znW1wMEfcMgq9w9HLg/9uXwcuhqm8KAZw4OSLNvQj6+Wdg6BU6Ont5aQdDTbzD/wJoFW6uC8vDOK0IT4S0BDvGEc0ilv2QnenMJFZnZfhHjtDGxShrERRl9BdX4X2K2eDGcr0P0PZrIoBywc4ROeiL5wlbR295oeuiEUShii98N3nfKzH+XOZ/I4KncExGnpnLruJ1cIadngxuoJ+zewM/arRC0Tl1AJltsQ4sWXd3NE2lFdxHgdCKYII8kcnIYDB3ihOVaUdHQNnAI9PnXHjbl/FAtPQO8+tUhs3pY5Dc81hhipVUUXIY3n6mhxf2pmY0HQXyP7xmQx6YSs/w1PJRBfuS1J4uR+2lV8NByWTfpmHJbKRFwTq
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(13003099007)(55112099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s0omNd06jRMD9pJdhvGZpn3khsEVP38fmIcJ7AEp1AqUyNhgWrCg9nnblA1R?=
 =?us-ascii?Q?zQHsDr3FAv/w4cNl0kqtF4qleKMoX3eVttFnOAkAhQM7o/0PsiOZ/+HyXntG?=
 =?us-ascii?Q?L6/xlVN1YEMscb9kHHwIBf+IymQ78TpE6l/T8S9IyJRnsU7McT+YO7mR7MB3?=
 =?us-ascii?Q?snbddMZp1b0pNDojDz0Ad3yavByS+EvLkA81pIvoWtJGsjC/W17gSSqjOzwy?=
 =?us-ascii?Q?xYiFimRdwaKLJfOOQOlTf4LHm0fhizpKJQDfdEp9LheNVqK0CQJ/RODtyBA3?=
 =?us-ascii?Q?HK8woo8Z2tqzXj8bMSmjy7Bw46EelEr6p6s8pWQk3LMESHke+2t37QrMwNr4?=
 =?us-ascii?Q?coV8LdTirZH5GrSNhQTbCZZGGZkStgdj8O8KmYCaW367WvuC39pUty3Gkj6M?=
 =?us-ascii?Q?S69hJnlHVYVA+TgQ9/28NPSmSZ1YkcKORXiriekMDbMe7JGJ14IJnbx98cwa?=
 =?us-ascii?Q?T5Jlh7l8+ieYO5EQeyrb1JTAjAQSpKM7NRs1xgMgx1lp3r4ozl6hgR49UolF?=
 =?us-ascii?Q?bv7CeDEww0BBUKrdlB3bBHXlFADJdwVnSLKLbVzhVu6WP3kQg0tblkGoXxFY?=
 =?us-ascii?Q?pmK6KlX4XG7jLi27cFiief5auNK5aloHfcUKTebHacjJnRi2t2WJEXg5gGht?=
 =?us-ascii?Q?ZGFx3fp6mqerCMng/AbJit2E5Npb3PuoU8VOHmZBUbLAJBCuL9o1ZC/lXcdm?=
 =?us-ascii?Q?uHEY165Kp5725QEx1bRNgqmiCXjJ+lip7yD6frAoXvU/bWZfezzeBHOYCm9z?=
 =?us-ascii?Q?5qI8q3diK7f3fuXjrU/pew+uHoIX2BO4BI1cGHjkGAUA8M7CQVBYDjkIUZON?=
 =?us-ascii?Q?l+bc4m01MHWzpqE7ekOHjFFpsz7qCemEpHPOU5+ahHZBAZ1wQTls+P6rE1Pc?=
 =?us-ascii?Q?+k8JDWC8jq9ityfqnIlbTF8WyriWeK5cf28mTbbusgHOQIgFOXXOg01R12D0?=
 =?us-ascii?Q?UQdC1K+4AbgB+7E5yLG2kFz4Ls1f7UzT5EMqVQeEwafCGlR99u+4jNJGBkXI?=
 =?us-ascii?Q?Sx/BVsSUWNOX5R07qYTbqnmlczMUhaXdlkhGP0z84uta8sROQjL1l3ANHY3o?=
 =?us-ascii?Q?m8RY7N1r29V/OKNM1UJ5P4eroN4d1pnJS67WVJZY5Y2Y9btISj6qCjTMQt8y?=
 =?us-ascii?Q?hgoGre4AkMffMNfDiXVT2JogxWGTN7rK71GI0LlqhEctYkV+29Kqz9oNBUB2?=
 =?us-ascii?Q?fWeRod01Z9PGgbiL7unQ1KsVkawiI2WJ6WvJ6H9snf12fH89oUNpHq7fz4Vu?=
 =?us-ascii?Q?lmXgZG6zvZVdV/WQf7DpMbusWa8lqONBmTK+FI29BQwTydK6EQfNCRzytqo/?=
 =?us-ascii?Q?3jimZLGEJqTMQUAfKMIlEhZLhz+ry4Uzz+lhgqfTkMsd1T09s7lIY1L+2ODF?=
 =?us-ascii?Q?lVsRWRs9EmLHAUUmx8YPgPjhXrlU3uEzjNKFHhQ8Wz17hLRDtVO1/6AhzDho?=
 =?us-ascii?Q?JdD/6YMSbrRBBFGdmI1GXRLCm8H4WM4XkPeA7Cxf5ytlAA2f7px0XoY/60My?=
 =?us-ascii?Q?fgDTGXvDAhPSKWTPpWpYLe8MfjXzWSbHb/wpMTyR3GyqGMEMqi11T3MIISe7?=
 =?us-ascii?Q?dDQD6bZa1qzPHN9/gKM1PsVNzRhlHz3rpOFRdMH8YP56hBegbPsPlUUWOSjI?=
 =?us-ascii?Q?6CkNnPMn/SDJMRQRug448H8rAwdUVNd9R+dOKYLewyJenmUUge5eHwcp24GG?=
 =?us-ascii?Q?fsyks1riWOeC4HcITQ8dTDkLSE3ZF8zgY7uahly6mVCQuOfLPBPiWwr82grO?=
 =?us-ascii?Q?o3qmrqt0PA=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ae3e106-be23-4d87-acea-08df5acc7ec1
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:57:25.7172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B34xW4nu22F67wX37AuARLl17ANIpY7psrcz34YJ3kxfZIZKszm/Qkiu5+qwwIq6lvkFXXFKNfwXaailw7kuqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8986
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 16:57:39 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25416

On 15.12.26 17:10, Pavel Machek wrote:
> Hi!
>=20
>>> Thanks for backporting ARM32 PREEMPT_RT support to linux-6.12.y-cip.
>>>
>>> In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34d4 ("ARM: 9463/1:
>>> Allow to enable RT", upstream c6e61c06d606) is included, but its
>>> CVE-2026-90305 fix is still missing:
>>>
>>> =C2=A0 8a58a41100ea ("ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WO=
RK")
>>>
>>> Could this commit be backported to linux-6.12.y-cip?
>>>
>>
>> Thanks for pointing out! Looks like we all missed this.
>>
>> Nobuhiro, Pavel, do you want the patch on the list, or will you just
>> pull it for the next 6.12 update?
>=20
> I guess I'd prefer Ryoto to submit a patch. Hopefully that will mean a
> bit more testing, and a better Sign-off trail.
>=20
>>> Separately, while looking at moving from patch-6.12.x-rt to plain
>>> linux-6.12.y-cip with PREEMPT_RT: is there any plan to revisit
>>> backporting the ktimers thread series (49a17639508c and prerequisites)
>>> to 6.12 / linux-6.12.y-cip [1]? That would also be very helpful for
>>> PREEMPT_RT users on 6.12.
>>>
>>> [1] https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/
>>> <https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/>
>>
>> Thanks for proposing. Did you already look into which patches exactly
>> are needed and how well they apply?
>>
>> I haven't heard voices yet that asked for it, but then I just realized
>> that at least some own users I had in mind are on the Debian -rt kernel,
>> and that one has the patch.
>=20
> Unlike the oneliner above, the series is not trival. Good explanation
> would be needed. (Is there unbounded latency in the current 6.12-cip
> with PREEMPT_RT?)

It's fixing a prio-inversion issue that could even deadlock (we've been
there...).

Sebastian said back then that the dependencies are only optimization,
but we might be better off to have them all, also to stay in sync with
6.12-rt here.

Jan

--=20
Siemens AG, Foundational Technologies
Linux Expert Center
