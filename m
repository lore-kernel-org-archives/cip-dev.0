Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4771.1796262907455289487
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 17:55:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=Kc2tYahV;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.131, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796262904;x=1797472504;bh=tmVBzNk/Jq4B43+CSYV485l310Wa7M3Rr06du
	CT2EFA=;b=Kc2tYahVkSaeTGPW9RUcXbLxu1zv4t0dY9kkNCORG7Hzv/oPY6c5l9xZ+kTN2t8MUJF
	y8dcP46wYWt8MtgOccWKRTKFa4WUHjjgVu3zdV1Dtz92yrGRhiFiGNB03dAMPL2pgeXVuqC9+o4KI
	2OIBo3Y8phePi1MPQiLgcQYGz/LViXGLrIw28A6TOCtkopSu50fgfcvcbiElbUd85FuuL0yljs1hZ
	Z27OxsJ+JwWSsmh29SM/qY3M0kd64OBFahAiJPiDLHi4gnFzvxAoSMLTrPhwX2vaDU6BfC/lfFKw8
	2tvLgxrn6vVGcttFcVyuQ6TTrPefaByz+y7w3CC6+c7Q==;
Received: by mo-csw.securemx.jp (mx-mo-csw1120) id 6B31t4i8199947; Thu, 3 Dec 2026 10:55:04 +0900
X-Iguazu-Qid: 2rWhnX7phpATazCaLp
X-Iguazu-QSIG: v=2; s=1; t=1796262903; q=2rWhnX7phpATazCaLp; m=LtKeEQWTIkaKCL9nuCwc16uB2dGblEtSBnMTe7H/9Co=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jfyPM4zwZz1xnl; Thu,  3 Dec 2026 10:55:03 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eDfEOXMEtTx8+p20Va9krZn+Qbz0cpExVAmuYh4Lmwf2GXdI1K27Yk6dX9XFxXWgOASaojSyR1t37hTNO4XXeckXY9iTH4yIf+Q9U2RHQJETcLnUrkTPGRZP8OYqyZa6K8WRGh6x0pByU5aXWHmNXU9I3XS/ff4ws/dtnZxNiI5txGlFD+XakQq8/Xe1RV6/j6Yh6CLtB2WAcbHsbKoOvFALu18U//5B+e3iWvhfWtQV3yjFoljzV+L3kH3UJaF1J2rWoq9dyeD6nAMpOjALo6tfzHMTRQtetqZsSI/PN8dJr6j4sPQlRqkYaAEehuOg0sC9n5x5+vha+a7h0HtjkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/jNMk+M39ntJDf/yAicu/r0m9mMCai+4qOrULHXAc4=;
 b=xKOhNVwj+ivGUtLJnkpumTyWLJKRdPZ0j6CvTB8NmdWWyY448NAJ6+BDQAWe+bMtqvmcrlIr7Fyjo6Q1PpiY3/aqUeLdOblAE2+xUlsFF2gpfVBUXhAHp7HONA6LduCKk7CxETgh1itb4q+kinKX4vWwzVMWysSyYzHftBodLYR2U21vlKyR7x76bnb+KmS16tt/7j28RA1Qn5/+DEmJcLKZMdsMcYO+kDz9uNHx9X3cTs1AwZ7V2uiFv3Muzeci5ApnR4Ctvy6v85IWZ7BQ65owhd3Cbygi7LgRQGAFiDmeFuVkw63xQNTMnNQeaOcoLL5a0Kfs20LE3ciDBO1iFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <pavel@nabladev.com>, <claudiu.beznea@tuxon.dev>
CC: <cip-dev@lists.cip-project.org>
Subject: RE: [cip-dev] [PATCH 6.1.y-cip] arm64: dts: renesas: r9a07g044: Add
 DMA properties to serial nodes
Thread-Topic: [cip-dev] [PATCH 6.1.y-cip] arm64: dts: renesas: r9a07g044: Add
 DMA properties to serial nodes
Thread-Index: AQHdfeMQJ3SHQKRNiEWwRw28rz47vrdKMPUAgABlteA=
Date: Thu, 3 Dec 2026 01:54:51 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB148187755D769C0468F8C5BF8CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <20261126201632.1459403-1-claudiu.beznea@tuxon.dev>
 <axB2fhOrob-D1MkD@duo.ucw.cz>
In-Reply-To: <axB2fhOrob-D1MkD@duo.ucw.cz>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TY4PR01MB15235:EE_
x-ms-office365-filtering-correlation-id: d769ba0d-d6e4-4a93-e882-08df50e06b6a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|38070700021|10067099003|56012099006|261009223027099003|22082099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info: +HwmiX7HMrpPIOFY77OWDKEyDBREMY49PJwDz4gGrIYKPEUxd5gTwOecnum7QQMOjy76H8wur9nLRSglkuwh0j0bWA/BKnbEmsnrfLicapsBeNVXFQt9Ltbp0oUyba8XVxe2KrUZD8fgJAtTqJzCPnmOCr4viwxftGnHwOsstIT49qTvMUzkw7rtbHjw99kA2PS/oiwwwK+E3qw/CqZNEcHlxvP9y0niYSDMQ2x+G9pRDd5e8gbF1ePf3YhhAcVsMZsNWLvGw1fiap1BPJ28HJp/3lyQ1F8TyVwZ18VW1qzkgwbhDEPJgbPIZhrSQsl+yaFR4LD5ZZBLZOrK7d8wAxy6IrxoCIlrtrfSewah556DJauBYtytLQzuHKaZJ0L+dH1UFzLwFBD8yjX/A3pE2/wPCIJuOArgw1pFmBXQ6UJFd+oi+351BNZKo1bH6c6L9RN3UZtrOa0h7xzhZs9z72pinz8tZw2bbz5eRSCkzmE+J1dP/K6OfSNGhIMKQSrTdSOb6GqVF3AgXAtVUWpk21pSGvkNbhUSMyWamgkmcuFp+ejAXOYnM646xbgmNRVHurUw/6s52ogn/ITY8QqQXlkOzNaG+rfgE08uy+DKcYGuoFfVHzFJAkoywxES0nPIN3wQc18K5b65i0jQZ5LXfxfmaBEtb+MdSikG5ZqUpTlJjc59BzK0+49ozgleERIwpwNa8K2XGzbhneDqkxarcYCFAHfme0kiZ7hM+Hh7D2A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?czNsNnRtZkoxL2UrSm8vZHBHQTU3NTZld2kyRHNpcFpxNnBBU1JSZDAz?=
 =?iso-2022-jp?B?cVJINmpqRGhTeEtKeDBwNFpRdlUzOEtxTVpLdmsrekpUTzNzMExYa0ky?=
 =?iso-2022-jp?B?d2ZaSjlZVi8vWTFTbnJNU1prM3NCNm44YjRzbjJETUZ4eWJ1aDA0Rzlq?=
 =?iso-2022-jp?B?ZlN1V2FBejk2RkU1QlpTOG9mWlZWeEZzb0RKczF6S3puQm41SCtFaXpQ?=
 =?iso-2022-jp?B?Ny9EQ2pMdWo1Wi8yRHVaQWJsbVdsK25lZnhpTWNmN2JYYTFJQ1dhSzl0?=
 =?iso-2022-jp?B?U0ZHUE9pRTRtRjA0ZERJN0xVd3Vzc3hJa3RYUzZFbXVlR3BMZlNyR0hK?=
 =?iso-2022-jp?B?Zkt0UmE4d3J6bXd6ZzZIVjVVT0IzUVoxMUg5MFljckYvblNwY3lJaEpu?=
 =?iso-2022-jp?B?cU03VjFpYSswbDIydjJUT2Y3aHQ5YXd3cXQ1eHBQb0lIbHN4MVBtRTFz?=
 =?iso-2022-jp?B?YWw1RStpa3prR0NITWVYekpoUnNWaWVDZDJzTW95V2VqWGNOMHJFTXF3?=
 =?iso-2022-jp?B?Y09ZTUJTbk50c1NZbFo5K2RvZExEUCs5M0tIRUpMdDl5S2l5SDAzWWV4?=
 =?iso-2022-jp?B?cURDS3dqMlBxcUovckhZNjh2SUc2MVNQTUt4YTcrcUpVQk9EQzM1UXRS?=
 =?iso-2022-jp?B?T3FHbUVDQW9yMHNoS2dVbWNWdkk0YzVRQXBWVDJXQUNTbmNSVnB0Umsy?=
 =?iso-2022-jp?B?SlF1NWVSRFRDbkdmSzFpU3BXTDF4d1V4dU9Ndk9KVEpCRGYyT09mSzhi?=
 =?iso-2022-jp?B?Y1BqaVZGWW1YRENnakdOSzIzbUFZYllEeWRDSWpZYkJIYnhIZHFqVjN1?=
 =?iso-2022-jp?B?N29uZjFjd0NsQ0YxVllFYU8xd2I5emhKOXNFTGFsZ0k5S2x1WVZyMWpS?=
 =?iso-2022-jp?B?WEgrbFV0Tm84MGgwUHhqYnRUUFEvMzZwOThUN0pmdEFYK3RidU5oWU1E?=
 =?iso-2022-jp?B?bFJjQlBnSXlUYVQ4M1ZqckVvTXJRcDNiVFJiZTJnQkw0K1lDU21QMDFP?=
 =?iso-2022-jp?B?UGppU1VUMHk1SEZUUWRXTlU0NG9IeEVzZGk5QWpiL1gwNzZIdjZGLzQw?=
 =?iso-2022-jp?B?aTNQN0dxdjdBM1RMN1dzcHlrOUNwRDFOMnhVZkJic2RZbU1LTkM0RzRC?=
 =?iso-2022-jp?B?cGE4ZjBFOHlyb3VCMTFoMjR6eFlkMjZuYzhDZGpRQ2cvS2dLanFmbWJO?=
 =?iso-2022-jp?B?My9IdEtvcFdTSklwVUVOYjJzRXNiQ3JvMHZWWlNuUituUGh5ZEZETXdD?=
 =?iso-2022-jp?B?azlMbXFQREQyd2FiZGJmamgvWFErZThPeDlwaXdOcnpEclhETVJDaVpa?=
 =?iso-2022-jp?B?d0ZTTldCVnBGUEg2ZFBncnZONVphQ0JiQkpOWit1RDFOZ3BvbXZBVGJu?=
 =?iso-2022-jp?B?OVNWUTBGV0xSbnZYRlN5NGFFcHRJbXI5VlFEL25BY2ZjK0NDbmpDelEx?=
 =?iso-2022-jp?B?aHNzWm1DTWxkMVNPdDR1YVVrajNDMkFHU1BoRXNjUk1TK0FwOVJwdmtH?=
 =?iso-2022-jp?B?TDMzczdoSFZLRnppY0FXM2FBK2hFM21QRENDeHZtRWEyTVBSSmJLbVlE?=
 =?iso-2022-jp?B?N09vbWVVelFlK0xXd1JRMGhMOWVHOEFmWFp3RmlQR2ZzS2pXS2NUdXJl?=
 =?iso-2022-jp?B?UVUyRGZMb3gxVGxjNVlKc1RIWmNwMnY1OFUya2xwQTQ2ZjZxUk4rdnNs?=
 =?iso-2022-jp?B?Y2ZDbytLS1lyaDFGTjg2TDdzV016enlWQzdPVXBIRVZRNGZJR01uTUdR?=
 =?iso-2022-jp?B?Y3V3bWNHL3RhSTQ2Wk8zZ3dNdzBYVjNSL1NvYmQxRlJiVTVEK29BS2F0?=
 =?iso-2022-jp?B?NXl4NWplUXkvbEprRUVmNkhKNWozUGpIR2hBczZvYnFFMFowZnlPTCtF?=
 =?iso-2022-jp?B?TldHTFBYcHdTeEhsL0pVb0p0cjc5MVE5T2FRaDZlMDNza3hBRUxvaW1U?=
 =?iso-2022-jp?B?bXUzOFNiVWxsaXBXOXBrSUNTMGdoYmNwbzIxclBTQUlmbnN4S04vSnpx?=
 =?iso-2022-jp?B?QlpNMWpBOGZua2pNdDY1c3ErUzFsYXB3TXJhNG1WR2dXM29tV2JkYXRL?=
 =?iso-2022-jp?B?MkZ2enN5Z3dGWWdKd1M0RVZhaEMvT1BIWVNhZTlxV0VEZURBV20weUQv?=
 =?iso-2022-jp?B?U2MrYkNHcFFOOVAvbG9wdGJGQVpIUUpZMkxldnM1S3BnSXRBaC8xMDdn?=
 =?iso-2022-jp?B?NVFmdDcrM0lKelZNdEtFc3lyTWJyb1Rpa2N2RlhSWmRyWlc3UTBKc3Vr?=
 =?iso-2022-jp?B?ekhTcmlGYjBlbm9yUU50b0NleEhlMHQ4cnRvQXdXSUVtQ2U2NFArekRl?=
 =?iso-2022-jp?B?a0hCZzdFTWZybDRZbjVMUXlsUFJaQ2NFQWllTTZWS2pSNGdVeFdFZEoy?=
 =?iso-2022-jp?B?WXgrakc5SUlDMWxjN3gxeWQ0Vy80QlBDMm9JUmZURGs1ZjBrbWJacFlo?=
 =?iso-2022-jp?B?WDRmWC8yWkFvTGdyekl2VlJOekd2OGlNazJCY1ZQcW1nMjhSMDBUSVBT?=
 =?iso-2022-jp?B?dnpuRUw3UDU1dEhJUEdsd3JwcElrVVVzTWJBOU5jenAzVEVJM2NLbm1q?=
 =?iso-2022-jp?B?MDBrUkZBdz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OJusGHv3NKlIJe5Rd+zg6yvo3jQK/4+1d4g+O104cM2MWBR2hi84QAE2zJy8mFDj3/g+pxSiqpFQ3tDFk1VATtFiLgphV7KqwTqTsxyvVQ59yJIKFmjLLZ0fK/2TtB1eC83ZHiIjaoLL2mTnV0biw8HuBnFLEfrvFBWzRap6lzR6GuEcWQQaaAbJxqcUm1wkZ0Tjmf3WAskq7xk/T/8BbPd9yyBqeUBxDa7CtX9D3O+F6EzAWfWwXa9r+x7gEOuorTorZ3uMJzZyv3IHbb7VLJ2ZzCgoqvXOVwa9CktYpnh2cW699sXB7Pz7ZpwkrVXLwao/i2j6A1JSUNvXIWFeIA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d769ba0d-d6e4-4a93-e882-08df50e06b6a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 01:54:51.4483
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JHxy3mCv71tFkAbUUYkPd2+gN/0QWtI9HwatfiKCpwCeRQoGraon2NOD1PaZLcyXwAel3HpDcWozLrqET9HPOKml2oJ0oR1jqTZKNPFOI8ZIH74KrGXAsCBQb7gF63oW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15235
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 01:55:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25289

Hi all,

> -----Original Message-----
> From: Pavel Machek via cip-dev <pavel=3Dnabladev.com@lists.cip-project.or=
g>
> Sent: Thursday, December 3, 2026 4:50 AM
> To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
> Cc: iwamatsu nobuhiro(=1B$B4d>>=1B(B =1B$B?.MN=1B(B =1B$B""#D#I#T#C!{#C#P=
#T=1B(B)
> <nobuhiro.iwamatsu.x90@mail.toshiba>; pavel@nabladev.com;
> cip-dev@lists.cip-project.org
> Subject: Re: [cip-dev] [PATCH 6.1.y-cip] arm64: dts: renesas: r9a07g044: =
Add
> DMA properties to serial nodes
>=20
> Hi!
>=20
> > From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> >
> > commit d61a35b0a3e43ea91781c41e02046b7d73fb3f1e upstream.
> >
> > Add DMA properties to the serial nodes on the RZ/G2L SoC.
>=20
> This looks okay to me.
>=20
> Reviewed-by: Pavel Machek <pavel@nabladev.com>
>=20
> I can apply it if it passes testing and there are no other comments.
>=20

Looks good to me too.
I applied this with Pavel's reviewed-by tag.

Best regards,
  Nobuhiro

