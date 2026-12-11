Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.71])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6659.1796971973300838589
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 22:52:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=Ksl7hH2w;
 spf=pass (domain: siemens.com, ip: 52.101.72.71, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHKRU6pweCN2m6MuG+89YyCDrTxyiKQtGV/rBTi5Zlsjn0RMmrButCQlbx6dts3gX+JIkyXE1VPaUoRu2Jw+dSriNvQy9TXB9m9LTIT9QjGcIbgffXI28Eyxg40gaXl2X5JkcvcWClSu3dmfPPsZZ2D7dvxzQL5J3eXarccvJKZs9W2Lk9KUTUpt2kmbJfRSkAEDKm8B6jGOFebE83J18CSCbneTv/CXniSCjsbOeWXm9dA4IpzrDqP6njTo1YbvhtI8PxdoTxLiNXxYJuz4x4633vrr4sn/SfH+QizQOCQtmYDzzIBBsSyLPE3BwZMLIoBSwjJh+NQn7nuxviyJ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yMZyaX0/9HldVpT9T6k2YOoSqWebv+RiQr1GDbCR3oo=;
 b=cHxVR3xezDY+B6IhSngr/m396tkyng/mNUJvx23in4Mse/0hZfQNhbl/v04w0v24SDDZ4Cw/XBRmzasM+QkBK4LKlVhdkWRauyqKp5TmPHByAYGYIP9rV3EBHw25CwEfRNyvyVubLvL2bYzo0fzQ+LuTlhKa1KzP6klRi+ZSKGPZJbqSRijvitZXd18melziGE9LcjMbFt+fWAmh1ISptMRK3hQUjwcjW/VRh4kpkxplmP+E/a1q7qWmBmB3I+/MfyIzslfX3cxJMjtnJC6DpyNYr4ZSqUge2hI10vKopFC0SliQHlHN4GM18ao2HTfkymsHj0+qd3GlTZ26KnSpAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yMZyaX0/9HldVpT9T6k2YOoSqWebv+RiQr1GDbCR3oo=;
 b=Ksl7hH2wAhLEFk7LpxSFpaV83UR7DdqBYyGGBwvot8ijN0wi+wdKkr7l/6yCibKFzBI9Zd8vmj8GtDxXeC6otWUoyq285XHbegnaRGdeGf2mbWyUlEUSxvQhBOX9jXgQPOBfpPTCYFlVvi6py+tUG1ITog8LN6ArnYG4LC4wL34kcDXgFerv0vEHUc3GGj9tJHQLtwcydTYpC5KnwUalAnjrp/6Z8gBrVsDeoPPdIvDArQUfJTdLslSxWllxVkf00AfSLgCznYypkQnuXXuWc2axvCIjR6N956LXvC3+W0iDggq8G1kLt5IF5ljIIQL937xz9aEsOjWQOReJv2uvyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VE1PR10MB3821.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 06:52:46 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:52:46 +0000
Message-ID: <df14d901-04b2-4486-a019-c4d1eb399dab@siemens.com>
Date: Fri, 11 Dec 2026 07:52:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd
 compressed wic images
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
CC: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-2-quirin.gylstorff@siemens.com>
 <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
 <f8c33072-3e09-45c3-ac82-e4ad30bb7dd7@siemens.com>
 <2e585d52-df13-455a-af06-7bdec9a27a1d@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <2e585d52-df13-455a-af06-7bdec9a27a1d@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR5P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VE1PR10MB3821:EE_
X-MS-PublicTrafficType: Email
client-request-id: 647e90aa-d6c9-4b20-976a-b0cbb90b6aa2
request-id: c1afdeba-f541-45bc-a7aa-08df57535d2a
X-MS-Office365-Filtering-Correlation-Id: c1afdeba-f541-45bc-a7aa-08df57535d2a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|4143699003|6133799003|261009223027099003|3023799007|55112099003|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|10067099003|261022115727099003|261021123027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: jO8UWpzM75a45FaPKk6oQMWcqsjSmVbsFj0Sn/+gJ38GeKABL2yZdC7BCqzzybIgtVFXlzYBSgq5jzKgIiX5sgj47gbXTn5+UpJn9IJTZomxda0tUMC7hMrrv19FTW/wwmxqviPcCVNTTIKBydvt1fEDEze7ZfbXJzZ8EuIU/hvJg+Aor/ZNi/IU/z+hvgA2FjRXiExUElrw36Ku9OzIvdGNPKiEBWPsL/Ai2d8fQ/uzmV2VtxKGy5ShtqOezZBLjy5ejFK6xo0I2up0G8Z76444lIZ4/IYaqpZKkcM7vbITHpP3lD5Khgih9Bh6NA83O3UZRq6d2IEVu7u0yw1p8ecFiDi+JhZv5JV+bhcwI2SrhXuFvvHDueJW+v0PCseiB/Jq45qyNNIGmgvXL1lOJS6t7nl61A8EIRJ8r+plHMH02xorJTtwOoqGIymsthml86upJPLZAmqUtzzdZ9REYc/CQnIgRNwJzw/OqK5ebxzuWnqYQj4VtPwE4/k3FlYgKkYVj3Z0mE5psyw3lbD9panEW5iyoVchBzgO/vJd4cax88YINDA1JNJRJd5lbQD9YKD633sFPLpJvSIc44uIaI0Y9Abu1q5TDnqI57+Y+w5Xy4/mj4nwS6IW39VyGECC
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(55112099003)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(10067099003)(261022115727099003)(261021123027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ODeayjDJq/hjY31ZD9Z7+imNjNzhPtUchAEfPG+NF9osZsxQ9Ed4aKPXXdhT?=
 =?us-ascii?Q?aeQlz4S3mj1vHTN/EZ2pcm8pTCbD4Up7q3oPM251MOsFCvGHEQoOlbgeG2l3?=
 =?us-ascii?Q?RWZAkCqTZKMYQ6itGd+eT1iPA488tz+7EW7YyyLvDMg3UbhGinTFKM3i57hA?=
 =?us-ascii?Q?F/MKJ/dg6zF1UKUqvcVqKj/5zyhRh/Ur/dmdi5psVBt9Dd4PnvKtWjMfbEjl?=
 =?us-ascii?Q?hIADot+igqLf/HY2ri9csIPs0hHJcep8MUTPUXXfH0fPKize3wA6PNIqK0zL?=
 =?us-ascii?Q?R+RZUQxnCl9/ae84ZMDS7NUlGA+v6d1tsU/Xnu86LBtLVAiBVRa63sb5gQc9?=
 =?us-ascii?Q?jIjMrAQq9I1iWDNEU+gM54bBTRpQ9lC1vayrC/Zj4frHveGYBjPb7y3GOlWw?=
 =?us-ascii?Q?7Uf/qp/MdQ3kr5L89f1VXMKXCZ1E8Z/sgJZ1E9hyqaSBLM5zSClHKtD2GKEP?=
 =?us-ascii?Q?quURKUJ8Ac/h5wGaxJZOzQX1fn7JPxT+lwLqNkYTWwOy3ASZCJlMMjCzW+lC?=
 =?us-ascii?Q?j1aWLdCk3rxBtrWe44vaskiShfPx5yKa6GklmBBacqwLjFbXCOAvc6c1Ksm6?=
 =?us-ascii?Q?LOfo+oAWIwrudrsrWVYMnWbWENHjldZs//rDpyREmjpACh1JeZA3YX2n38Tr?=
 =?us-ascii?Q?32vOvkWDya6mKxcWBlwH1msxgYj90UDlVB512wrLUWo96nwJGZYTBWVYthol?=
 =?us-ascii?Q?wnsKBt3UidxktJX7QCF7f17HTiK+bj4hcBHNawIDmVBtosHN++sGYA8hk6+9?=
 =?us-ascii?Q?OWJwSiOfHCs7Edm6Pb1DzgiqLLREY2Er+PWxqgLm0F8zG3xMwhn/Gg8wyxQr?=
 =?us-ascii?Q?0C/ZtRIBs9WyoQh9XvkPPfUG6cAhuac6scLrBOZit8INgqatPz7ILgaF+y5N?=
 =?us-ascii?Q?5++BPJtaouwKUcmdf7wCudZGw4IUkqGkLs0cMBXQBO+68Ub8tLiyB6V8zRT2?=
 =?us-ascii?Q?yeG/rOCGYmPviI8XpfM/hzvjypvd8MCcbThOkZ47PWxZQmsqgjtjuJPIVEyF?=
 =?us-ascii?Q?YlJSjWjufbwGZM6UamXChzgWUViV4RYLNeE71te/GZ7qc1U2K3v+d0fz2fYk?=
 =?us-ascii?Q?HKp+1ZKGsPS5dBjpo6DHZXDJH3FEQiPVLMO1/u/wrRGPFBw5pmW/nGyoNJl1?=
 =?us-ascii?Q?RoZwzymM3Gy65aE4hB2F5Y6jGGFyo5q+loMV3xOZLV7Jeg/WaRPKrfeDDLtE?=
 =?us-ascii?Q?5AcTjHlPA+JgDIJhqeBz/ARf1NTT4UDH/mBcgzq2JG4qfTasgW7f5UsiwOts?=
 =?us-ascii?Q?2sZ92BvwhM2DkBdqyRA+aQWL/AFT/ornOhylrgwbvrl5OTLCGI4WUbHNuN6x?=
 =?us-ascii?Q?KMROiafBKUI4MlW8qR2p2JFxw0Qv7nnneLe95fZ5/FcqKTRM+kImAzIUOsAU?=
 =?us-ascii?Q?HkmOb+KXbyjMv7DYnXFIR4Doy7QimmYfDBcNzIG7+PnghYxq+so9HNQ0hkdo?=
 =?us-ascii?Q?y+QaPdpu/AvCx5SEf81cCIJyj/UJymN5mEcqtboE3LQ1pOti2+lPgklwfk92?=
 =?us-ascii?Q?IyQ+Nsqj+NRCWeIu1L+NLt/p2rHIHIfeEtDdPEh64Kroy5h8hxZvKWDdLXLv?=
 =?us-ascii?Q?kx2XoVqe/HIED36yjPvwXxWjF+ivSvihP1Mze+2FW10QW8RaaJ0NOwNo8FJx?=
 =?us-ascii?Q?/VABHJmSX56N3qr7t7qyTHPF8jFPzPEKBAotQrDv/4rR1oAKY/pd4gI3kfy6?=
 =?us-ascii?Q?p8dhSb4HLCpzeUWiQ5LZhj6xbHWHapw7I7XbxLxdGccRgKBt0i86P2ijwPcv?=
 =?us-ascii?Q?ixtj82ZxtQ=3D=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1afdeba-f541-45bc-a7aa-08df57535d2a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:52:46.7819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CP3Oi6bkUbMV72e7OOlAVh0QJMzoYFl3+fBdjKXlIZoSWpF/YPbjWnXOTiflDSsK1A2Tu6ZS45RDy6DQy9R+LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB3821
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 06:53:03 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25349

On 10.12.26 19:41, Quirin Gylstorff wrote:
>=20
>=20
> On 12/10/26 5:10 PM, Quirin Gylstorff via cip-dev wrote:
>>
>>
>> On 12/10/26 4:22 PM, Jan Kiszka wrote:
>>> On 01.12.26 15:15, Quirin Gylstorff wrote:
>>>> deploy-cip-core.sh compressed the wic images with xz -9 after the
>>>> build,
>>>> and every LAVA test run decompressed the image again, which is slow.
>>>>
>>>> In CI builds that deploy a wic image, Isar now also produces a .wic.zs=
t
>>>> through the new kas/opt/deploy-zstd.yml, and the deploy step uploads i=
t
>>>> without compressing again. Local builds are unchanged. Decompression i=
s
>>>> about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
>>>> zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
>>>> +0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the
>>>> LAVA
>>>> templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
>>>> compression from the file extension, as it did for xz.
>>>>
>>>> The reproducible build check downloads the deployed files, so it has t=
o
>>>> change in the same commit. It compares the .wic.zst files directly and
>>>> decompresses them only if they differ. A difference in the compression
>>>> alone is not reported as not reproducible, but noted in
>>>> diffoscope_output.txt. A corrupt archive is reported there as well, an=
d
>>>> the partitions are still compared.
>>>>
>>>> The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
>>>> and *.tar.zst.
>>>>
>>>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>>>> ---
>>>> =C2=A0 .gitlab-ci.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++
>>>> =C2=A0 .reproducible-check-ci.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | =
14 +++---
>>>> =C2=A0 kas/opt/deploy-zstd.yml=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 19 ++++++++
>>>
>>> Please no extra option. Just switch to zst and be done. It looks like n=
o
>>> one needs xz anymore.
>>
>> The question is then what about local builds should the build wic or
>> wic.zstd or both.
>=20
> The option was a possible solution for your comment in https://
> lists.cip-project.org/g/cip-dev/topic/122363639?msg=3D25030#msg25030.
>=20
> The alternative is add wic.zstd to each IMAGE_FSTYPES setting for wic.
>=20

Just limit compression via zstd to CI and leave the rest alone. I don't
want countless options in the menu that add no real value to our users,
just deliver confusion.

Jan

--=20
Siemens AG, Foundational Technologies
Linux Expert Center
