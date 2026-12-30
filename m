Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.158])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13357.1798628552858439881
 for <cip-dev@lists.cip-project.org>;
 Wed, 30 Dec 2026 03:02:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=akunuri.sahithi.d23@mail.toshiba header.s=key2.smx header.b=cgadHTxC;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.158, mailfrom: akunuri.sahithi.d23@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:MIME-Version;i=
	akunuri.sahithi.d23@mail.toshiba;s=key2.smx;t=1798628525;x=1799838125;bh=vk2U
	8yOJoT58MeXu0Hr0lb4cJT/FpNJv3jnQfBx53po=;b=cgadHTxCmG9jHL6no2QuZC9jcy6cf8tkDS
	9oy2IN6GobWBKaDPPeAojEfmJIIpAIN0uxEzRmCJwMx0UHGw3OZo7JU3g5CAM03JA1gqJ9wXaEk3T
	OuCdcRjMsukkiYcGqBRFgJNQCYz57Nwvu1VL39sSAtuwu2mAgO/FIYLXQHd3PLr884eh9yh08wZRt
	+qJ0UYxZqqoWeGBGxAInDk6hEEWA4WRu+T6UWAPSZ7EBrDYQMecU1oUWQoBQCrkWW6sT5a0M+5IHd
	nVeGrx9gsHkpEc8itK7iay/cGyLk1u7abLwxN3eK3Vb0LK0MERU0DEzc5oA184p+MYW5mntSrkxzA
	==;
Received: by mo-csw.securemx.jp (mx-mo-csw1122) id 6BUB24v03945084; Wed, 30 Dec 2026 20:02:04 +0900
X-Iguazu-Qid: 2rWhnX7piZhakuJp6Q
X-Iguazu-QSIG: v=2; s=1; t=1798628524; q=2rWhnX7piZhakuJp6Q; m=x6ihPU2YGenqI7F49XWt7NuwC683Zm+NW6i/NYbGMNE=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jznG33bXgz4vym; Wed, 30 Dec 2026 20:02:03 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a3/bmZ+SEvd18zlt2pR79EYTo4/QxQ+GdwwnZWhsXY6z+sT3r1kYTNOeGHMiPEmWLBpxzlgD2nokCqbiuPkc15jYsh1cgoMqYCs4DnVHS9ScQi0HIURco6fH2dzlYroeZhTtfmCvrilxwHjtUVO5fUi2AsEfCWs2lcruxyuN+LH1lXE6N4yUo22ywQp1XDOue+TbE1OL5WM8yyh5bjX0hMof2tVDRNmb5kKHPmOb8rNEWmtPNQcM+URHh7acurDAraD4WrHmXxx9ds6/DTfFx96aVjSWUh+krLiA17+jkBcAHMRXoP9OqjtM3cH+1xslzA6j9LOJ/b1vJxH4x3tNQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+TejOu/liPAiyevbT9duOvqEiR0Q4TBZK7oLfFyofao=;
 b=KTHaYxweqZAelmivjwrR3Y687CqT+Veqmfb9786/JPJDouLzctKovt3+RxXIA8MowIsUqF6vV/mT6IfnqHibd7ZDAkai8RKqF7YDVPo+VKCO5Fnxz/T/y+u3+suwHD+zdbFmvhI2t+RCj0BZYwlPhCOkhnXoH5XGbLgc/sMJZYwcoyLBlFbLj1U3zMuMlGw8mQtCmFEqgywOriYw/Y3+d6eAV7Rh4QZapzjPhj2OErm0Z0yUjyKz5tA00QfFG6ETQmDF5fHJWL6ZRpEfRdFDAwCqkmJJ0WrRyXsc4qsdiQyVQcnkHIAlOWUQJBfHLKG3CErQCqJJk/OogKuTuL2lUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <akunuri.sahithi.d23@mail.toshiba>
To: <submit@bugs.debian.org>, <rmb@debian.org>
CC: <cip-dev@lists.cip-project.org>, <kazuhiro.hayashi.f74@mail.toshiba>,
        <kumar.dinesh.h95@mail.toshiba>, <adithya.balakumar.f33@mail.toshiba>,
        <shivanand.kunijadar.v45@mail.toshiba>,
        <akunuri.sahithi.d23@mail.toshiba>
Subject: [cip-dev] PATCH: libconfig: Enable Autopkgtest for libconfig package
Thread-Topic: [cip-dev] PATCH: libconfig: Enable Autopkgtest for libconfig
 package
Thread-Index: Ad2YSwYq4NbS3YUWTQ2FZwYd4taKHw==
Date: Wed, 30 Dec 2026 11:01:59 +0000
X-TSB-HOP2: ON
Message-ID: <OS7PR01MB1515798DB396FDFC0C0B1C99FCB20A@OS7PR01MB15157.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB15157:EE_|TYYPR01MB13952:EE_
x-ms-office365-filtering-correlation-id: 4d188f6b-33dd-4805-fd36-08df66645366
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|261223233116899003|366016|6049299003|23010399003|1800799024|10070799003|11063799006|56012099006|261009223027099003|8096899003|4053099003|13003099007|38070700021|18002099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: rGx0B7iDMSyC0lg9nhL9vfqiC5bZjpopcLKWbWWJC+rJ135/k0niE/6j4YYEDkCFr902eL6XHHvp3VvWNkc6KMriHI9dLe7I4NgYE81n4UQDlTwAPG7bbKru6wp5CLdDImcmjP76yqwaVBajvIxgoeR/RDFtvJOPRrkOLNz3sb3PymHscNnIQZgf3Jh+kgpHRpLpEqadICtsFNWPhwjkrHKGsWvx72nSqs5iCLcsB3QEm6pZVLTJ9DKHLwW2XEUxBPweNsHeX1ws/JgUvR3RFEMU9gxgypvFeoNIyfmD14tU6plnQSTq78BY3xSaFQno1fQ3CF/MeRYEkIRus8nGyUo5XAatOOxCixREnA0UkTt8HOtgOzvOEkQgt/eRMRvjU4g/IWhV27QiqzeHiRPSbblziqaoJajW3+7urAII2t6EopWpxMMjoSqMOxVl94M+7++93QJjjpQ8oIac2MWquUnZabeBJ1ipgEDHa/kic/QkrET/T0e0X2/IQTcUjlZ1vY5H26u6+wYgAkUrG9iHiYUrvGc7O2FFQOqukaQ3sgI0FVHtmAMxT2qTX3grp3RQceuEpCb3JTXMTr52tmaPr1zxOk08xDJV8DDaN7DJej+xuk9hKYcVkG/M6XE8rx4ja75nQiIg2gGy+Qp0/fwsRIoPidYKtZr81dXV98GXIRnWFY6JdcO3+WtdGMXXW6fH
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS7PR01MB15157.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(6049299003)(23010399003)(1800799024)(10070799003)(11063799006)(56012099006)(261009223027099003)(8096899003)(4053099003)(13003099007)(38070700021)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?ZTEyMTFyMFVQWHZyYWVNZEg5N1Q4MVM3Sm95YWszTWpoTEpSKzRITFNt?=
 =?iso-2022-jp?B?TFcwcnVpUEZhcitkSmFyVWZZemVBdUQycmc1bTIvYUJnUFdZZ0pZRzgr?=
 =?iso-2022-jp?B?MEF6bEdHQ0ZrWEZ0ZGd3ZFFwVTZ4QVZBaWRIK2V0TVpYbjB3ZldrdGpx?=
 =?iso-2022-jp?B?ZG5pQXZjSlQ1Ui9lS0dMaERxOFhDWTN5ZHRLMm9vVm5mYXk2MVZjem80?=
 =?iso-2022-jp?B?NkszWjIybkZFSHBYbkVEakF5OXBSSDBqVmdIMUNZb29ZNG5BY1lJdS9C?=
 =?iso-2022-jp?B?Ym9lcUJFVzFyTUoreW1RNWV6WTRiQ3pTaWpUdVNnZElUT2JqTkZSR0Qz?=
 =?iso-2022-jp?B?eUlybjIxbmhDN0tyMEJSTTdGVWY5UGR4ZStxMG1EN0RWQllpNy9DSDVq?=
 =?iso-2022-jp?B?MDE4bGRmUjFDZmpzU0hSRy9kSnJJRnVHeEUrbjlvay80bFNKZUFaMWRT?=
 =?iso-2022-jp?B?UXZxaVlPZmQ3WUg5WjJZNHgrWUtERmZkTk5QdWJoaDUxaG1DMlpESVVi?=
 =?iso-2022-jp?B?WFBXSGZrNko2YWJtM21ua2lHaUh6MGQ3cTI4MDFUcmY4Z3k0QldFd2FT?=
 =?iso-2022-jp?B?ZjVYTms1OTJFNzdibEdhaWtMcDZyVHVCYmI4cjhmb2t2VWNha0w0azlU?=
 =?iso-2022-jp?B?SFR5ZGMwVXFuamsydjhFdm9VRTBxdjJjbXZFTHVvWDg4cllJVXdVd0lH?=
 =?iso-2022-jp?B?MjRjM0ZVRGlrN3FwN2dZdmk5RkRrRVptMzVHeWxaUXBKakM1dWtvOUNy?=
 =?iso-2022-jp?B?UngwelFLZ3dSUEt5Q0NSbWhqTEVQZVZVWWsyUnFSYU43Mjd5QUZ1RSts?=
 =?iso-2022-jp?B?MVhldVFKRUV4L2duMitVMEJJUTRmR1BxK3VXS25mMFJmclkxdTQrMmk3?=
 =?iso-2022-jp?B?K2dkSUd3OUNQM0FiaXV1RTFMYkg0VVA4TERPMWFzdFJnb2F3eUxndmV1?=
 =?iso-2022-jp?B?bmhtcDl0amgxRDE0b3JBdzkrUERPQTFoc1ErRC9qTDhFMFExMndIUW1G?=
 =?iso-2022-jp?B?MmU0VWpUbitNS3d3M0R0L25EZWVUa3VlL1FqcHlLVHFDOUNKQmwwbmdG?=
 =?iso-2022-jp?B?emJ0bDd5UjlERnU0ZWNaU1RTc3Q3Qm9nNkxSMkRmQXZxWU92SnF0QVpv?=
 =?iso-2022-jp?B?RkFCdUQ1M1JvYWV2UUhEL0gyMEhyM1JPVU5zalZ1clV6b3FUdWI1MlRB?=
 =?iso-2022-jp?B?Mk5pRDNMaGFOODJ6Y2czS01TZ0lFVDdHQ1piK1ZURGNSY3NuMHFrZDBa?=
 =?iso-2022-jp?B?alNyMmFBT2MrUDRPNlZPZVQ4Vnc4UkYvbjBtenVUQVZpbDVqVFcrTVIv?=
 =?iso-2022-jp?B?dVpFazI0VDJYQVR4RVVSdEh1cW5FL2pSak1RMTlWbThOU2FNcVB2ZXhi?=
 =?iso-2022-jp?B?WStDQXZaaWxJRzdPbTNjT3ErVXJOcGJyNEEzL1lZSU1ZVXFJK1RlSmlR?=
 =?iso-2022-jp?B?YVIrcUYzNHByb1htNEpKRitzUVZBU1E2YW9MTzlvb2NJdnR1ZUc2WFJx?=
 =?iso-2022-jp?B?d29qODJlYkd4QmpyVG9wU3AzbHlBcm1wU2E0TDZxa3lPWGJoaU8rSFU3?=
 =?iso-2022-jp?B?T3c4WjU4SkhYTE9kdEVRQ1VHNUUzb2dLM092VkNBYUNGVW1qS2diNEpv?=
 =?iso-2022-jp?B?S2hLdUMxQ2xTQVJRVCswY2Z2RlhCRi81VXltK1B3aERGMmxLak0yWmVa?=
 =?iso-2022-jp?B?bGk4bjBwWTRQTXJ5Qk5CWFA2a0c3RllWN0R1ZUxWcWx5WDRoRDlQRG9R?=
 =?iso-2022-jp?B?eWRaNjZFQ1g1ZlE0QUpNT1g2WTlnV2diZmovbVJlWkhUanJ4QUxES0Yr?=
 =?iso-2022-jp?B?Qnh6eUFxRjdNck9FeGh1QldQYUpnZXNRQjlCOEo1TkNJa2twdjVIRWlV?=
 =?iso-2022-jp?B?L2d6bDJZVDV6U2Y3WXdHbWwrRHNDTlR3MTNEcWRhZFYzQ3RPZUVkREps?=
 =?iso-2022-jp?B?bkVZYi83eGJPV0N6WWhIeFRjRUV1MW0rVmFmanpLUUp2akI2WHRYNFZy?=
 =?iso-2022-jp?B?aHNPYW1YckVuK0JDb24yL28vcTFwV0pTcEJRN1JpNGZMU1JRRlNvUUht?=
 =?iso-2022-jp?B?dk45eWMvSW42WXBRMEF4T3pURnZVUnRHL3lJRGpyMldBeGRaTjVDMnJJ?=
 =?iso-2022-jp?B?MFY3VWo1RWp4UnFhOFU4VHp5OW5JUHhTOE9tUEJPT3BPUjdFUzV2bDIx?=
 =?iso-2022-jp?B?R1REeEtQdVY5OHlveldvd2lDdUJranFkOVZKMWV3dzVrdHphNzBsVjR4?=
 =?iso-2022-jp?B?Y01aS3FZVXM5NXRSM1hTY3J3MDh3aVZSVXdxSE1RejFsS1BaKzBZTmtZ?=
 =?iso-2022-jp?B?cTY5Z0pEVW5TTFVKSkZvSU0wbnpZMStLaVlTUG1PbFN2Q2swSU1ZQk1q?=
 =?iso-2022-jp?B?ZVQxVW9lVkxNQ1phcFVScjdqMTNoYy9YZlpzV0JjaGpPUkU0eE5pZlJP?=
 =?iso-2022-jp?B?ZHQzeUZxaGZWMmVPTWJoOFV5K3ZFU2gzSGl4M1VTTlFZY09xRksvemFR?=
 =?iso-2022-jp?B?ZExac0kwSUFteXppQWxaSXZHZFFtVktkRndXbkpUaEdlT2x3RllhclY4?=
 =?iso-2022-jp?B?a09YT1lEVGY1d2JKV2k3V2RLeVZJYzZxUkVERTgyRCtseUdC?=
x-ms-exchange-antispam-messagedata-1: wklugeQQWEuTRJvIBFEmMw4MHQl5tEzFmA4=
Content-Type: multipart/mixed;
	boundary="_004_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: e1eZ5INXTV2Q9IqmAHiJ/yD9wcakcSeDEU8QIPbM/F6lfpxYnHx8sJCrmzWqsFL+lH4Q80u0WBF3TyLZTjXvXPLJl1fkIkvlcWJSE6+cazYGkfjEgHCuKA6Vv2XztUl8LSpXT3i8y1oGEcDSEG7MRNpGxFPC5lY8WEcg5jwRCoj9BOI+KGUtBfr69kSycFQLX0oIvt68R8cgzgogzB44LmGH+CdWJoHJvj7JwZnSOn34fVLxWFYyC94lc/EuYjAm0QeF2ifDOf1vqEAAexVO6qsM5+I3ODp0W+brzrHLl6zU0fPstC88LVhU5j78UioJv2HvRdo2sU7ca6vdmztblw==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB15157.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d188f6b-33dd-4805-fd36-08df66645366
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 11:01:59.1792
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oNAEH15OZ52xYjteaVqbRIv4QGP7hyFpkk0bfEbCn8GntqIH4nOglYnfvbN8GqleWi7sYYsmIIyKvDv1Z1pjOZc7k6BYWrvdKIv9cwmz0OCQIQMlcBGQjj+NTMYrvg6N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB13952
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 30 Dec 2026 11:02:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25498

--_004_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_
Content-Type: multipart/alternative;
	boundary="_000_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_"

--_000_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

Source: libconfig
Version: 1.8.2+ds-1
Severity: wishlist
Tags: patch

Dear Maintainer,

This patch enables autopkgtest by adding basic tests under debian/tests/ (c=
ontrol and upstream-tests) to validate the upstream tests using the install=
ed debian libconfig package.
Also created MR:
https://salsa.debian.org/debian/libconfig/-/merge_requests/2
Please review the patch and provide feedback.
Kind regards,
Sahithi Akunuri

--_000_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_
Content-Type: text/html; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-2022-=
jp">
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Aptos;
	panose-1:2 11 0 4 2 2 2 2 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;
	mso-ligatures:standardcontextual;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#467886;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Aptos",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#467886" vlink=3D"#96607D" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Source: libconfig<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Version: 1.8.2+ds-1=
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Severity: wishlist<=
o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Tags: patch<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Dear Maintainer,<o:=
p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">This patch enables =
autopkgtest by adding basic tests under debian/tests/ (control and upstream=
-tests) to validate the upstream tests using the installed debian libconfig=
 package.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Also created MR:<o:=
p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><a href=3D"https://=
salsa.debian.org/debian/libconfig/-/merge_requests/2">https://salsa.debian.=
org/debian/libconfig/-/merge_requests/2</a><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Please review the p=
atch and provide feedback.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Kind regards,<o:p><=
/o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Sahithi Akunuri<o:p=
></o:p></span></p>
</div>
</body>
</html>

--_000_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_--

--_004_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_
Content-Type: application/octet-stream;
	name="0001-Enable-autopkgtest-Add-necessary-files-to-enable-aut.patch"
Content-Description: 0001-Enable-autopkgtest-Add-necessary-files-to-enable-aut.patch
Content-Disposition: attachment;
	filename="0001-Enable-autopkgtest-Add-necessary-files-to-enable-aut.patch";
	size=1536; creation-date="Wed, 30 Dec 2026 10:39:17 GMT";
	modification-date="Wed, 30 Dec 2026 11:01:58 GMT"
Content-Transfer-Encoding: base64

RnJvbSAzNzA4OTEwYzAyNjA1YzhmMTRkOGNmMjNhNzMwNmRjY2Q0OTRjZDhmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYWhpdGhpX0FrdW51cmkgPGFrdW51cmkuc2FoaXRoaUB0b3No
aWJhLXRzaXAuY29tPgpEYXRlOiBUdWUsIDI5IERlYyAyMDI2IDE0OjQxOjM4ICswNTMwClN1Ympl
Y3Q6IFtQQVRDSF0gRW5hYmxlIGF1dG9wa2d0ZXN0OiBBZGQgbmVjZXNzYXJ5IGZpbGVzIHRvIGVu
YWJsZSBhdXRvcGtndGVzdAoKU2lnbmVkLW9mZi1ieTogU2FoaXRoaSBBa3VudXJpIDxha3VudXJp
LnNhaGl0aGlAdG9zaGliYS10c2lwLmNvbT4KLS0tCiBkZWJpYW4vdGVzdHMvY29udHJvbCAgICAg
ICAgfCAgMiArKwogZGViaWFuL3Rlc3RzL3Vwc3RyZWFtLXRlc3RzIHwgMjEgKysrKysrKysrKysr
KysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBkZWJpYW4vdGVzdHMvY29udHJvbAogY3JlYXRlIG1vZGUgMTAwNzU1IGRlYmlhbi90
ZXN0cy91cHN0cmVhbS10ZXN0cwoKZGlmZiAtLWdpdCBhL2RlYmlhbi90ZXN0cy9jb250cm9sIGIv
ZGViaWFuL3Rlc3RzL2NvbnRyb2wKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMC4u
YmU0ZTJlZAotLS0gL2Rldi9udWxsCisrKyBiL2RlYmlhbi90ZXN0cy9jb250cm9sCkBAIC0wLDAg
KzEsMiBAQAorVGVzdHM6IHVwc3RyZWFtLXRlc3RzCitEZXBlbmRzOiBidWlsZC1lc3NlbnRpYWws
IGxpYmNvbmZpZy1kZXYsIHBrZy1jb25maWcKZGlmZiAtLWdpdCBhL2RlYmlhbi90ZXN0cy91cHN0
cmVhbS10ZXN0cyBiL2RlYmlhbi90ZXN0cy91cHN0cmVhbS10ZXN0cwpuZXcgZmlsZSBtb2RlIDEw
MDc1NQppbmRleCAwMDAwMDAwLi5hMzI3NjA5Ci0tLSAvZGV2L251bGwKKysrIGIvZGViaWFuL3Rl
c3RzL3Vwc3RyZWFtLXRlc3RzCkBAIC0wLDAgKzEsMjEgQEAKKyMhL2Jpbi9zaAorc2V0IC1ldQor
CisjIFNhdmUgdGhlIHVwc3RyZWFtIHNvdXJjZSBkaXJlY3RvcnkKK1NSQz0iJChwd2QpIgorCisj
IFVzZSBhIHRlbXBvcmFyeSBkaXJlY3RvcnkgdG8gYXZvaWQgbW9kaWZ5aW5nIHRoZSBzb3VyY2Ug
dHJlZQorY2QgIiRBVVRPUEtHVEVTVF9UTVAiCisKKyMgQ29weSBleGlzdGluZyB1cHN0cmVhbSB0
ZXN0IGRhdGEKK2NwIC1yICIkU1JDL3Rlc3RzL3Rlc3RkYXRhIiAuL3Rlc3RkYXRhCisKK2VjaG8g
IkJ1aWxkaW5nIHVwc3RyZWFtIHRlc3RzIGFnYWluc3QgaW5zdGFsbGVkIERlYmlhbiBsaWJjb25m
aWcgbGlicmFyeSIKKworZ2NjIC1JIiRTUkMvdGlueXRlc3QiICIkU1JDL3Rlc3RzL3Rlc3RzLmMi
ICIkU1JDL3Rpbnl0ZXN0L3Rpbnl0ZXN0LmMiIC1vIGxpYmNvbmZpZ190ZXN0cyAkKHBrZy1jb25m
aWcgLS1jZmxhZ3MgLS1saWJzIGxpYmNvbmZpZykKKworZWNobyAiQ2hlY2tpbmcgbGlua2VkIGxp
YnJhcnkiCitsZGQgLi9saWJjb25maWdfdGVzdHMgfCBncmVwIGxpYmNvbmZpZworCitlY2hvICJS
dW5uaW5nIHVwc3RyZWFtIHRlc3RzIgorLi9saWJjb25maWdfdGVzdHMKLS0gCjIuMzkuNQoK

--_004_OS7PR01MB1515798DB396FDFC0C0B1C99FCB20AOS7PR01MB15157jp_--

