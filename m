Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.5])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1894.1796928094965294305
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 10:41:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=nYcL4n4M;
 spf=pass (domain: siemens.com, ip: 40.107.130.5, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePaftWitgEHLikhx5UUjDS8YQ8yaHNwDCJK6UwgxxJc6XOYG1YyAIDmYn5p4MnBEFjYDzaJEDpsM+w+bD7NjhR0zDOadzI/GixQW+5YlMFTtMfy34zrotsExHb7Tuj8Yk0OChMgmqwv43m5+9xkZKVjRyestLw+NbTfeC9f9R6p/bm07HaH+YiZ9Hsl3sgfa4HPcxZw4n6g8i9kTWwDTBxbNyZzk+lrZUDyGizC0s7VKR+I1kBl3xbvljguQfER73GteDgBROnfl2WUqZ1LWMlfezpsyoMcOrz9qFJd6LstOpI8OrdE1Vl7kBSCd3rUnzI62we0mwzpo5slPJP1Jdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3bjEGWsQG5pxf8WyuATHxWGLTlmSWwV7d6BVFXKmQBo=;
 b=vbY7GzRDHtaS9cMGDCSKFS1qgtwSPzcnJzaRqWVOukP96x5A3Ux1DvHFHHSXMlFXfhjJ5eMggC5hoB0dCWOKyEw1dtyv7lZnhXA8zvw8Z5rPQPr3OrhTCX+9JBPgumOd/gBq7Niu7ruki7k8X3NCDPenCVVW18t30fTx+RdMigApTy+U9FNnHYZgtkTrTb9oBV5iYd4xmnvdlJXTpkJrO4zg724N9LfO7K5hPgGDpUKOSROQ/oDSEPIKrYi5R8KGoybrkojuJqXAfubZybEqQXnAvJsIqEb62grtde5BBQwf3LsTYh4n7b7xP75tb8iL6lCDDZ+Cplrlmj9FSjFRZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3bjEGWsQG5pxf8WyuATHxWGLTlmSWwV7d6BVFXKmQBo=;
 b=nYcL4n4MvvsrvbCaxEAqzuf2oXcqz8o8kvhj6qYgIwUfXA6e4jhqZvlNiBuUTs4bKEs1E7LwShlZiN7hPIUvXoxAUEN0j4pfhBTeDMb5CHOr855dPEUzygsfdJ4/Y4GXq0uM9PP5gOv0LciDdr2khYpnykUE9sHUWegir30eeEVbzRuNjdQ9aMoZiUS7pmfMKgG8kXO9jhH6WJbpzsgr99M+RUSia5eAioPv1F0UOR9aEqm2yUiAjj/DBtQjQgktBHPb9Z0HZN9v9Ck9mZzrwv+0PoTZxxf0/7qbj7ZPlC8fC6aLJYuKzDWw1EEFpcq0jUvlMz96D0ypszFu9dG/ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AMDPR10MB9501.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 18:41:29 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 18:41:27 +0000
Message-ID: <2e585d52-df13-455a-af06-7bdec9a27a1d@siemens.com>
Date: Thu, 10 Dec 2026 19:41:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd
 compressed wic images
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
CC: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-2-quirin.gylstorff@siemens.com>
 <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
 <f8c33072-3e09-45c3-ac82-e4ad30bb7dd7@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <f8c33072-3e09-45c3-ac82-e4ad30bb7dd7@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0024.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::11) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AMDPR10MB9501:EE_
X-MS-PublicTrafficType: Email
client-request-id: 83bc3f9b-bdc7-4f44-8409-3f144823bdc9
request-id: 7e9e60ed-c26a-4f34-bdc6-08df56ed32f9
X-MS-Office365-Filtering-Correlation-Id: 7e9e60ed-c26a-4f34-bdc6-08df56ed32f9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|23010399003|1800799024|366016|376014|4143699003|11063799006|22082099003|18002099003|3023799007|10067099003|55112099003|20052099010|261026135527099003|56012099006|261021133027099003|261021130227099003|261102123227099003|261026130827099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261026140227099003|261022115727099003|261022113327099003|261021123027099003|261009223027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 3hPlAiX6OVNRqHa/pivwPZ/iEA8MO3bvbR/YGkw3ICiSuvSxIwQxMVsOvLnv2kYdcs0l2CO27KFFRb7ZeClZ64kAkrmfyL/D5nC788YiPoIbSCXWnWX3jlesyK8mnIqK+c3jtRTdr2sPa58dcd4hWrM9MclgaAzk+/pCMv4UolAGu8gxJ5MOeM834OK7E3iiaLcNMNaDsub4TEKnMvTRYQr8N90ynDsxIcBg3V5PNkrE+UJdS6azeb3Pjz60BeLLDZzIm3mcvUio2AuPEUKhpX9lL3ToZcZCCRFRReUO6Ag8DkaYXIXAlMWqmLmQoJubqC3h0bil7T/uQzDnw3YhIyWZkqNYP6CpEwTgVg2XavDObl2NpRan+iCOnLqYTsLL0PMTZXSgdo14bzG+iT/cMTC6jC34/orsSylQMazJhMM+3qQVzwTPJi3hK0EhHp+3g7X/mniS+MyHEz7z7P7NkPoxgX5idomPVxgC4yEG+4lBDha7k7lgj04lIfDgCG1foAKrLfPfVZdv44UP4dwhpdkztz8X5oDt6OdeGq+XQxnrgZ2aNgB0h1Z+aJbBVmdNlyuxtKTc3IzhbMNj2KGJmJJHs3YSw1GGKWV/MZyL2oYCYe/RNVEqkY6zmWBM15SX
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(4022899009)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(55112099003)(20052099010)(261026135527099003)(56012099006)(261021133027099003)(261021130227099003)(261102123227099003)(261026130827099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022115727099003)(261022113327099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sg/BLsTt1p9e69xML/+htMVvb+YOROnEOLHXde0fEXVY/PaWS6ShWJ3pZ2gN?=
 =?us-ascii?Q?tK0ctPUWp7a4q+sBG17bi1grAFX1pKfXOkDcKkT7rBsX6bLnftvZ3nD2QJ7p?=
 =?us-ascii?Q?QCHFGWeMlkHaTYkyVI/ZzASC9RO+7GswceNOUqIa4fnztmfFeJapoGo/jBWV?=
 =?us-ascii?Q?0yF49R7+EyPyxiVA/C0XccgeUwq9iksHk8Cx5vIytY1ivX0WeLCkb8DzkcqN?=
 =?us-ascii?Q?AxmE57uhm3ZffIJC6jupbKyD4LeeuPYnOqMESOMHexT24etmYSNac0+1Oy/x?=
 =?us-ascii?Q?EEtImM2qGgXCKNHBPCXw628kzwLzo//aHS5u0S0SQnsuWEvRRt51FV+J5CsZ?=
 =?us-ascii?Q?cIAUuvAV/ok1Z/F6bD/ptgiBZuyQCUmmToSDuEgPxiT5p0Xgq1I+ED+NVcr7?=
 =?us-ascii?Q?VPbdn+UFM1DS2IY9smRgiPx28BO3GRSmDynRUuVB+bIwY2TD6ichxxKwx2YE?=
 =?us-ascii?Q?LHNPugkGTsPyvhYIvxtVJuKvOkmU966LkCJnBtIAatokqnkvfp73v/tS8aP8?=
 =?us-ascii?Q?paifOs3PnvfhLGcbdAl4Z5pOxdrXwUzkLWcvDcFha4fnU6ZCEbwCZl4nPm2G?=
 =?us-ascii?Q?M6GndbB5Z1g+SyseuNa9WpqKvffXdCQORy+qJ+5TNuo8B+4wH76k7R7fckJr?=
 =?us-ascii?Q?qnO0b9WF1a4tEZZgCaQ0zyU728G5MyQvRmh3dzi6n8/mLNfoWJPOonLRsoDp?=
 =?us-ascii?Q?ayLp+nugxaeBuaQcXB+2UfaIzYRDOc441wA3h6VLRI43Ov5wQnR1LzDyDuEy?=
 =?us-ascii?Q?fhrlhAUdW5W6piyufdxzpWzVE+gOBW6yvKZ/yMTroxXpJ0rE9/g6xIYdOYz1?=
 =?us-ascii?Q?uPZdqA1HMjZBo639pgdIqw4WHAcU5ojwa5hhSz1sntZToEa2Atkc0GY6JyJg?=
 =?us-ascii?Q?J97MjS2UF9iTUIltkcRLycC9HX3yITuFptCxb/Qr0rTuj5vuZLMSCcGveYbD?=
 =?us-ascii?Q?BvVrVqmxeYsbIYEjM2P/1Nk2fDY0GkPG+6BWFLL5w8pbzsRrnTYogjRtpi6e?=
 =?us-ascii?Q?ys5tPGii36fz0/JBHK0ycSTdM1bdFaL07PmUE07ZR+oqiCizjiqqmbMHac4l?=
 =?us-ascii?Q?ewXmGUERTpcPcgy8XSmfHu/JLQXmQ9x7Yp8aLoWYNTGu0+ux/0LTYRjE1x8e?=
 =?us-ascii?Q?cEvvyi4N2PSvhdz8V2fhtBovL6KnPiXFvS9T0z4laYlvPnMOn3Dda4YcnAby?=
 =?us-ascii?Q?koC5IoDsUcxZ2YwpkY+8g5enOr+wgwK6u/OiZ3SPp7NH5sF3ECr0ccX/QuzL?=
 =?us-ascii?Q?Ri+g0d2FDXhM9fxYC53Y7CCNFlHRT053ksPSHBnSdLrL8XzKu0clTbD0M+37?=
 =?us-ascii?Q?8O7YKgUoG1jpnoPDxRnFouDNZzQbCs6ptR+26z1GrHOihHdfyj/uag/vm1I6?=
 =?us-ascii?Q?6nlcrPbA1QYMf5TfFqL+spN5gW6D8W5/9if/liAULVUEtG9egdbT2p6cfb1U?=
 =?us-ascii?Q?4u1seX5J/Zz8itcCQL458PXZPaBJ3AdKesASDpm/33LKxfk/RnJ2RY02ftJ9?=
 =?us-ascii?Q?xNGNmUEExocKCBBckfw/0KKQYSmaqKzrG1UPt4DIqhtKvUfF94kVXiRelk8B?=
 =?us-ascii?Q?W783bNTcvVwTVQaaXrRhy3n+MbkfejTTeQSdvZGqV9FMOC4fXsXVMrhlbXXC?=
 =?us-ascii?Q?BQPF313g5ehOZaLtMtCGTO0wPh7rYFXROKt2Zz7hXTHOLbMLAjlVoXYOpWpu?=
 =?us-ascii?Q?FTbZ28UKwEUAH4j22uJrKTvM0YedfS2c1KpMeJ6vWHaPUN2o+lT1g06ZPINm?=
 =?us-ascii?Q?frdEu1OzyJ1yeFO0xXWngaWW93K66zw=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e9e60ed-c26a-4f34-bdc6-08df56ed32f9
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:41:27.3734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N9kLLIRnMoXWj2QtDnAT/g0RgOgmbVbbRFr7UIh3tB+2ZT96gf7F+5EoDPMwIAC4myh4Pn4aj0hdfF6yjMDE0DEJWWGIrZngvNRjMumJE0w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB9501
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 18:41:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25347



On 12/10/26 5:10 PM, Quirin Gylstorff via cip-dev wrote:
>=20
>=20
> On 12/10/26 4:22 PM, Jan Kiszka wrote:
>> On 01.12.26 15:15, Quirin Gylstorff wrote:
>>> deploy-cip-core.sh compressed the wic images with xz -9 after the build=
,
>>> and every LAVA test run decompressed the image again, which is slow.
>>>
>>> In CI builds that deploy a wic image, Isar now also produces a .wic.zst
>>> through the new kas/opt/deploy-zstd.yml, and the deploy step uploads it
>>> without compressing again. Local builds are unchanged. Decompression is
>>> about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
>>> zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
>>> +0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the LAV=
A
>>> templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
>>> compression from the file extension, as it did for xz.
>>>
>>> The reproducible build check downloads the deployed files, so it has to
>>> change in the same commit. It compares the .wic.zst files directly and
>>> decompresses them only if they differ. A difference in the compression
>>> alone is not reported as not reproducible, but noted in
>>> diffoscope_output.txt. A corrupt archive is reported there as well, and
>>> the partitions are still compared.
>>>
>>> The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
>>> and *.tar.zst.
>>>
>>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>> ---
>>> =C2=A0 .gitlab-ci.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
>>> =C2=A0 .reproducible-check-ci.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | =
14 +++---
>>> =C2=A0 kas/opt/deploy-zstd.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 19 ++++++++
>>
>> Please no extra option. Just switch to zst and be done. It looks like no
>> one needs xz anymore.
>=20
> The question is then what about local builds should the build wic or=20
> wic.zstd or both.

The option was a possible solution for your comment in=20
https://lists.cip-project.org/g/cip-dev/topic/122363639?msg=3D25030#msg2503=
0.

The alternative is add wic.zstd to each IMAGE_FSTYPES setting for wic.

Quirin
>=20
> Quirin
>>
>>> =C2=A0 scripts/deploy-cip-core.sh=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 9 ++--
>>> =C2=A0 scripts/repro-tests.sh=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | 49 ++++++++++++++------
>>> =C2=A0 scripts/submit_lava.sh=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 2 +-
>>> =C2=A0 tests/templates/IEC_template.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 4 +-
>>> =C2=A0 tests/templates/M-COM-x86.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
>>> =C2=A0 tests/templates/secureboot_negative_test.yml |=C2=A0 4 +-
>>> =C2=A0 tests/templates/secureboot_template.yml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 4 +-
>>> =C2=A0 tests/templates/swupdate_negative_test.yml=C2=A0=C2=A0 |=C2=A0 4=
 +-
>>> =C2=A0 tests/templates/swupdate_template.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 4 +-
>>> =C2=A0 12 files changed, 81 insertions(+), 37 deletions(-)
>>> =C2=A0 create mode 100644 kas/opt/deploy-zstd.yml
>>>
>>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>>> index bf21e744..bb75e27a 100644
>>> --- a/.gitlab-ci.yml
>>> +++ b/.gitlab-ci.yml
>>> @@ -72,6 +72,9 @@ default:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - if [ "${security_test}" =3D "enable" ]=
; then=20
>>> base_yaml=3D"${base_yaml}:kas/opt/security_test.yml"; fi
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - if [ "${swupdate_version}" =3D "2022.1=
2" ]; then=20
>>> base_yaml=3D"${base_yaml}:kas/opt/swupdate-2022.12.yaml"; fi
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - if [ "${no_kernel}" =3D "enable" ]; th=
en=20
>>> base_yaml=3D"${base_yaml}:kas/opt/no_kernel.yml:kas/opt/targz.yml"; fi
>>> +=C2=A0=C2=A0=C2=A0 - case ":${base_yaml}:" in *:kas/opt/deploy-zstd.ym=
l:*) ;; *)
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${deploy}" =3D "enabl=
e" ] && [ "${no_kernel}" !=3D=20
>>> "enable" ]; then base_yaml=3D"${base_yaml}:kas/opt/deploy-zstd.yml"; fi=
;;
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 esac
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - echo "Building ${base_yaml}"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - kas build ${base_yaml}
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - if [ "${deploy}" =3D "enable" ]; then =
scripts/deploy-cip-=20
>>> core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb}=20
>>> ${CI_PIPELINE_ID} wic; fi
>>> diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
>>> index f8a79527..29e771ca 100644
>>> --- a/.reproducible-check-ci.yml
>>> +++ b/.reproducible-check-ci.yml
>>> @@ -15,7 +15,7 @@
>>> =C2=A0 .repro-build:
>>> =C2=A0=C2=A0=C2=A0 variables:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 use_rt: disable
>>> -=C2=A0=C2=A0=C2=A0 base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas=
/opt/=20
>>> reproducible.yml"
>>> +=C2=A0=C2=A0=C2=A0 base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas=
/opt/=20
>>> reproducible.yml:kas/opt/deploy-zstd.yml"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 release: trixie
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # This target include base + swupdate + =
secureboot + security
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 extension: security
>>> @@ -64,7 +64,7 @@
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 extension: security
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_base: "cip-core-image-cip-core"
>>> =C2=A0=C2=A0=C2=A0 before_script:
>>> -=C2=A0=C2=A0=C2=A0 - apt update && DEBIAN_FRONTEND=3Dnoninteractive ap=
t install -y=20
>>> diffoscope wget
>>> +=C2=A0=C2=A0=C2=A0 - apt update && DEBIAN_FRONTEND=3Dnoninteractive ap=
t install -y=20
>>> diffoscope wget zstd
>>> =C2=A0=C2=A0=C2=A0 script:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - if [ "${extension}" =3D "security" ]; =
then
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_base=3D"ci=
p-core-image-security-cip-core";
>>> @@ -76,12 +76,12 @@
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 local base_url=
=3D"${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/=20
>>> ${target}/rb/build${build_num}";
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mkdir -p "$dir";
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wget "${base_url}/${image_b=
ase}-${release}-${target}.wic.xz";
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xz -d ${image_base}-${relea=
se}-${target}.wic.xz && mv=20
>>> ${image_base}-${release}-${target}.wic "$dir";
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wget "${base_url}/${image_b=
ase}-${release}-${target}.wic.zst";
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mv ${image_base}-${release}=
-${target}.wic.zst "$dir";
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wget "${base_url}/${image_b=
ase}-${release}-${target}-wic-=20
>>> partitions.tar.xz";
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tar -xJf ${image_base}-${re=
lease}-${target}-wic-=20
>>> partitions.tar.xz -C "$dir";
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rm -f ${image_base}-${relea=
se}-${target}-wic-partitions.tar.xz;
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wget "${base_url}/${image_b=
ase}-${release}-${target}-wic-=20
>>> partitions.tar.zst";
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tar -xf ${image_base}-${rel=
ease}-${target}-wic-=20
>>> partitions.tar.zst -C "$dir";
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rm -f ${image_base}-${relea=
se}-${target}-wic-=20
>>> partitions.tar.zst;
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ "${extensio=
n}" !=3D "none" ]; then
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wget=
 "${base_url}/${image_base}-${release}-${target}.swu"=20
>>> && mv ${image_base}-${release}-${target}.swu "$dir";
>>> diff --git a/kas/opt/deploy-zstd.yml b/kas/opt/deploy-zstd.yml
>>> new file mode 100644
>>> index 00000000..c3fe66cc
>>> --- /dev/null
>>> +++ b/kas/opt/deploy-zstd.yml
>>> @@ -0,0 +1,19 @@
>>> +#
>>> +# CIP Core, zstd compressed wic image for deployment
>>> +#
>>> +# Copyright (c) Siemens AG, 2026
>>> +#
>>> +# Authors:
>>> +#=C2=A0 Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>> +#
>>> +# SPDX-License-Identifier: MIT
>>> +#
>>> +# Additionally create a zstd compressed wic image (.wic.zst) for=20
>>> deployment
>>> +# by the CI (scripts/deploy-cip-core.sh). Not needed for local builds.
>>> +
>>> +header:
>>> +=C2=A0 version: 23
>>> +
>>> +local_conf_header:
>>> +=C2=A0 deploy-zstd: |
>>> +=C2=A0=C2=A0=C2=A0 IMAGE_FSTYPES:append =3D " wic.zst"
>>> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
>>> index fe3ffb77..dc3a222b 100755
>>> --- a/scripts/deploy-cip-core.sh
>>> +++ b/scripts/deploy-cip-core.sh
>>> @@ -58,13 +58,12 @@ if [ -f "${BASE_PATH}.wic" ]; then
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 elif [ "$DEPLOY" =3D "wic-partitions" ];=
 then
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # deploy individ=
ual wic partitions, helpful for RB tests
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cd build/tmp/dep=
loy/images/"$TARGET"
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tar --ignore-failed-read -c=
Jf "${BASE_FILENAME}-wic-=20
>>> partitions.tar.xz" "${BASE_FILENAME}".wic.p*
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 aws s3 cp --no-progress --a=
cl public-read "${BASE_FILENAME}-=20
>>> wic-partitions.tar.xz" "${S3_TARGET}"
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tar --ignore-failed-read --=
zst -cf "${BASE_FILENAME}-wic-=20
>>> partitions.tar.zst" "${BASE_FILENAME}".wic.p*
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 aws s3 cp --no-progress --a=
cl public-read "${BASE_FILENAME}-=20
>>> wic-partitions.tar.zst" "${S3_TARGET}"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cd -
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo "Compressing $BASE_FIL=
ENAME.wic..."
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xz -9 -k -T0 "${BASE_PATH}.=
wic"
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 aws s3 cp --no-progress --a=
cl public-read=20
>>> "${BASE_PATH}.wic.xz" "${S3_TARGET}"
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # kas/opt/deploy-zstd.yml l=
ets Isar build the .wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 aws s3 cp --no-progress --a=
cl public-read=20
>>> "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 aws s3 cp --no-p=
rogress --acl public-read=20
>>> "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ -f "build/t=
mp/deploy/images/$TARGET/firmware.bin" ]; then
>>> diff --git a/scripts/repro-tests.sh b/scripts/repro-tests.sh
>>> index 4f30c414..cde03c35 100755
>>> --- a/scripts/repro-tests.sh
>>> +++ b/scripts/repro-tests.sh
>>> @@ -112,20 +112,43 @@ if [ -f "${artifacts1}/${swu_file}" ] && [ -f=20
>>> "${artifacts2}/${swu_file}" ]; the
>>> =C2=A0 fi
>>> =C2=A0 # compare wic files
>>> +# The images are deployed zstd compressed. Compare the compressed file=
s
>>> +# first and only decompress if they differ, so that a difference in th=
e
>>> +# compression alone is not reported as not reproducible.
>>> =C2=A0 res_wic=3D0
>>> -image1_sha256sum=3D$(sha256sum "${artifacts1}/${IMAGE_BASE}-=20
>>> ${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>>> -image2_sha256sum=3D$(sha256sum "${artifacts2}/${IMAGE_BASE}-=20
>>> ${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>>> -if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]; then
>>> -=C2=A0=C2=A0=C2=A0 echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${RED=
}Not-=20
>>> Reproducible${NC}"
>>> +wic_file=3D"${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.zst"
>>> +if [ ! -f "${artifacts1}/${wic_file}" ] || [ ! -f "${artifacts2}/=20
>>> ${wic_file}" ]; then
>>> +=C2=A0=C2=A0=C2=A0 echo "${wic_file}: ${RED}missing${NC}" | tee -a=20
>>> diffoscope_output.txt
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 res_wic=3D1
>>> -=C2=A0=C2=A0=C2=A0 echo "Running diffoscope on individual partitions..=
."
>>> -=C2=A0=C2=A0=C2=A0 for part_num in $(seq 0 7); do
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 part_file=3D${IMAGE_BASE}-$=
{RELEASE}-${TARGET}.wic.p${part_num}
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if [ -f "${artifacts1}/${pa=
rt_file}" ] && [ -f=20
>>> "${artifacts2}/${part_file}" ]; then
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 run=
_diffoscope "$part_file" "$artifacts1" "$artifacts2"
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fi
>>> -=C2=A0=C2=A0=C2=A0 done
>>> =C2=A0 else
>>> -=C2=A0=C2=A0=C2=A0 echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${GRE=
EN}=20
>>> Reproducible${NC}" | tee -a diffoscope_output.txt
>>> +=C2=A0=C2=A0=C2=A0 image1_sha256sum=3D$(sha256sum "${artifacts1}/${wic=
_file}" | awk=20
>>> '{ print $1 }')
>>> +=C2=A0=C2=A0=C2=A0 image2_sha256sum=3D$(sha256sum "${artifacts2}/${wic=
_file}" | awk=20
>>> '{ print $1 }')
>>> +=C2=A0=C2=A0=C2=A0 if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]=
; then
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # set -e does not cover pip=
elines, test the archives first
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if ! zstd -tq "${artifacts1=
}/${wic_file}" "${artifacts2}/=20
>>> ${wic_file}"; then
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # c=
ompare the partitions below, they are deployed=20
>>> separately
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ech=
o "${wic_file}: ${RED}corrupt archive${NC}" | tee -a=20
>>> diffoscope_output.txt
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ima=
ge1_sha256sum=3D$(zstd -dc "${artifacts1}/${wic_file}"=20
>>> | sha256sum | awk '{ print $1 }')
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ima=
ge2_sha256sum=3D$(zstd -dc "${artifacts2}/${wic_file}"=20
>>> | sha256sum | awk '{ print $1 }')
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if =
[ "$image1_sha256sum" =3D "$image2_sha256sum" ]; then
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 echo "${wic_file}: compressed files differ, content=20
>>> is identical" | \
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tee -a diffoscope_output.txt
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fi
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fi
>>> +=C2=A0=C2=A0=C2=A0 fi
>>> +=C2=A0=C2=A0=C2=A0 if [ "$image1_sha256sum" !=3D "$image2_sha256sum" ]=
; then
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo "${wic_file}: ${RED}No=
t-Reproducible${NC}" | tee -a=20
>>> diffoscope_output.txt
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 res_wic=3D1
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo "Running diffoscope on=
 individual partitions..."
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for part_num in $(seq 0 7);=
 do
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 par=
t_file=3D${IMAGE_BASE}-${RELEASE}-=20
>>> ${TARGET}.wic.p${part_num}
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if =
[ -f "${artifacts1}/${part_file}" ] && [ -f=20
>>> "${artifacts2}/${part_file}" ]; then
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 run_diffoscope "$part_file" "$artifacts1" "$artifacts=
2"
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fi
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 done
>>> +=C2=A0=C2=A0=C2=A0 else
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 echo "${wic_file}: ${GREEN}=
Reproducible${NC}" | tee -a=20
>>> diffoscope_output.txt
>>> +=C2=A0=C2=A0=C2=A0 fi
>>
>> The changes beyond s/xz/zstd/ are unexpected here and not explained. Can
>> you elaborate?
>>
>>> =C2=A0 fi
>>> -exit $(( res_swu || res_wic ))
>>> \ No newline at end of file
>>> +exit $(( res_swu || res_wic ))
>>> diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
>>> index 11f3a5c7..d36aed2e 100755
>>> --- a/scripts/submit_lava.sh
>>> +++ b/scripts/submit_lava.sh
>>> @@ -213,7 +213,7 @@ create_job_mcom () {
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # swupdate -d op=
tion does not work on M-COM, so .swu file=20
>>> is deployed to downloads
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grep -A 7 "deplo=
y:" "${job_dir}/${1}_${2}.yml" >=20
>>> "${job_dir}/swupdate_deploy_download.yml"
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sed -i -e "s@flasher@downlo=
ads@g" -e "s@wic.xz@swu@g"=20
>>> "${job_dir}/swupdate_deploy_download.yml"
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sed -i -e "s@flasher@downlo=
ads@g" -e "s@wic.zst@swu@g"=20
>>> "${job_dir}/swupdate_deploy_download.yml"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sed -i -e "/acti=
ons/r ${job_dir}/=20
>>> swupdate_deploy_download.yml" "${job_dir}/${1}_${2}.yml"
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # Remove the dep=
loy to download yml file once it is placed=20
>>> in the job definition
>>> diff --git a/tests/templates/IEC_template.yml b/tests/templates/=20
>>> IEC_template.yml
>>> index dd02bb75..bf7279e1 100644
>>> --- a/tests/templates/IEC_template.yml
>>> +++ b/tests/templates/IEC_template.yml
>>> @@ -40,8 +40,8 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_arg: '-dri=
ve=20
>>> file=3D{system},discard=3Dunmap,if=3Dnone,id=3Ddisk,format=3Draw -m 1G =
-serial=20
>>> mon:stdio
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -nographic -netde=
v=20
>>> user,id=3Dnet,hostfwd=3Dtcp:127.0.0.1:22222-:22 -chardev=20
>>> socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -tpmdev emulator,=
id=3Dtpm0,chardev=3Dchrtpm=20
>>> #imageargs#'
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.xz
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: zstd
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware#
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware_args#
>>> diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-=20
>>> x86.yml
>>> index 107243d0..01adee94 100644
>>> --- a/tests/templates/M-COM-x86.yml
>>> +++ b/tests/templates/M-COM-x86.yml
>>> @@ -31,7 +31,7 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to: flasher
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 images:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image:
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/x86-uefi/cip-core-image-=20
>>> security-cip-core-#distribution#-x86-uefi.wic.xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/x86-uefi/cip-core-image-=20
>>> security-cip-core-#distribution#-x86-uefi.wic.zst
>>> =C2=A0 # BOOT BLOCK
>>> =C2=A0 - boot:
>>> diff --git a/tests/templates/secureboot_negative_test.yml b/tests/=20
>>> templates/secureboot_negative_test.yml
>>> index a8e42268..0814b868 100644
>>> --- a/tests/templates/secureboot_negative_test.yml
>>> +++ b/tests/templates/secureboot_negative_test.yml
>>> @@ -37,8 +37,8 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minutes: 30
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 images:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 system:
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.xz
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: zstd
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 postprocess:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 docker:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image: debian:bo=
okworm
>>> diff --git a/tests/templates/secureboot_template.yml b/tests/=20
>>> templates/secureboot_template.yml
>>> index 723adb34..2a150b8f 100644
>>> --- a/tests/templates/secureboot_template.yml
>>> +++ b/tests/templates/secureboot_template.yml
>>> @@ -40,8 +40,8 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_arg: '-dri=
ve=20
>>> file=3D{system},discard=3Dunmap,if=3Dnone,id=3Ddisk,format=3Draw -m 1G =
-serial=20
>>> mon:stdio
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -nographic -netde=
v=20
>>> user,id=3Dnet,hostfwd=3Dtcp:127.0.0.1:22222-:22 -chardev=20
>>> socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -tpmdev emulator,=
id=3Dtpm0,chardev=3Dchrtpm=20
>>> #imageargs#'
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.xz
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: zstd
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware#
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware_args#
>>> diff --git a/tests/templates/swupdate_negative_test.yml b/tests/=20
>>> templates/swupdate_negative_test.yml
>>> index 70d4d770..950368f1 100644
>>> --- a/tests/templates/swupdate_negative_test.yml
>>> +++ b/tests/templates/swupdate_negative_test.yml
>>> @@ -48,8 +48,8 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_arg: '-dri=
ve=20
>>> file=3D{system},discard=3Dunmap,if=3Dnone,id=3Ddisk,format=3Draw -m 1G =
-serial=20
>>> mon:stdio
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -nographic -netde=
v=20
>>> user,id=3Dnet,hostfwd=3Dtcp:127.0.0.1:22222-:22 -chardev=20
>>> socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -tpmdev emulator,=
id=3Dtpm0,chardev=3Dchrtpm=20
>>> #imageargs#'
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.xz
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: zstd
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware#
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware_args#
>>> diff --git a/tests/templates/swupdate_template.yml b/tests/templates/=20
>>> swupdate_template.yml
>>> index 63b3b10c..cd1c98cb 100644
>>> --- a/tests/templates/swupdate_template.yml
>>> +++ b/tests/templates/swupdate_template.yml
>>> @@ -40,8 +40,8 @@ actions:
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 image_arg: '-dri=
ve=20
>>> file=3D{system},discard=3Dunmap,if=3Dnone,id=3Ddisk,format=3Draw -m 1G =
-serial=20
>>> mon:stdio
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -nographic -netde=
v=20
>>> user,id=3Dnet,hostfwd=3Dtcp:127.0.0.1:22222-:22 -chardev=20
>>> socket,id=3Dchrtpm,path=3D/tmp/qemu-swtpm.sock
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -tpmdev emulator,=
id=3Dtpm0,chardev=3Dchrtpm=20
>>> #imageargs#'
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.xz
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: xz
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 url: #project_url#/#branch#=
/#architecture#/cip-core-image-=20
>>> security-cip-core-#distribution#-#architecture#.wic.zst
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 compression: zstd
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware#
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #Firmware_args#
>>
>> Jan
>>
>=20
>=20
>=20
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#25331): https://lists.cip-project.org/g/cip-dev/messa=
ge/25331
> Mute This Topic: https://lists.cip-project.org/mt/122535862/1753640
> Group Owner: cip-dev+owner@lists.cip-project.org
> Unsubscribe: https://lists.cip-project.org/g/cip-dev/unsub [quirin.gylsto=
rff@siemens.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>=20

