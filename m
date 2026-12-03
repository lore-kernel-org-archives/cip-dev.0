Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.134])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4651.1796262814912829964
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 17:53:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=JBD6AWJ6;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.134, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796262811;x=1797472411;bh=sIiDOEG38bPswV2kSSTXRpybMmwwtFHjMhQbL
	2jDm48=;b=JBD6AWJ64PQDUdijVNfk3E/qraioQDjV9STGv3SLMsdWW0QqusHVGkjVfiRGovLuGvu
	4p6SkixfXG+Ioq+0Prvqz8sWlbxTN6vpPmw5s5j0/KxnRgsWDME5Yzj4/8qia44IajO/5jd+9PnoH
	RwC342KvTXxDOBSeKTBgVgtsnwnYrz0VUf9PdvhqOwPyGOAFlb3GPuKFY+kCNy8FAQmBjFwhUGZtX
	4tdGNT4hbZBj8e1/Bjf9xTmrRu5UyxZqSEVg/Lo0FysCvWf1g5Z4CPNlt2+WavD00W+w6b91wrZo7
	tMUNZlrmAKTfciEIjplKL5qKFGZu7H1iRSruZ7Sds+1w==;
Received: by mo-csw.securemx.jp (mx-mo-csw1800) id 6B31rUN82390947; Thu, 3 Dec 2026 10:53:30 +0900
X-Iguazu-Qid: 2yAb6Z6Jw1ZWjSGIAl
X-Iguazu-QSIG: v=2; s=1; t=1796262799; q=2yAb6Z6Jw1ZWjSGIAl; m=cemf3Sk8TqYTkJWyj5ZmGXA3tLJ5QNlWm/ur1CpW4EY=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jfyMK73QPz1xnk; Thu,  3 Dec 2026 10:53:17 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2hKzplSveQ9j5e0cXWzHCzcJmvLI66SjecxyZJGsfIJHfhmgKkZ9DCGkeorz3id8Iiy3iTFjKWxHp34CdgtSX1BJNioe2zh69hjWwudsB92XUyO7OPdgnj3ZvnK24oP/AJ/QiOcUt8HexKEqRq1jimdGI+cq+yBTg/4U7LkObkxKu76VoCbWKmQTfHLH9Grc2Xlftt6m7rfHg63on1IZ0sOZ8Vbd5OqGnNxsSG9awYLS96a7Kwk92k/eYKoRbk3SEt3LalDs8wdyEkvnJudsLQpSDnh0oPxbtv+AGhOHE0luwxdZ7dfiwy/5Nk+P2FjOoiji37hxzp3tjVW1s3x6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ojQ5S0spJC/zyaPw4TsY3a1uqQTNVaExk7Zj0N2cMC4=;
 b=qDkBY4oGOt+NpeEXZxT/FuzRrz7IXryhdgEg9p3M8CdqoYLFHXSpv2adao6b/AYdgwVCZbXECFIn+Qj5RbTdzanriqNhciVOiLhgcZSBwceVDULW0oJV7jc2etNcOdQLMQz4gE4dIN7euki6Yd1CJkOFCtp7SFP6oeoo0Kb5VGkKXVfZh5BrrazATZMZgGlzBNLyCtSa3yRjDEIfqBCTiGeIf9GPzYv06zeY/RKHohhswne5MKDTcpxD9w15G4D1b0P+VCrxATSNSYfr9zuu+obOw5VpYPL91wVePgVSLYUeybi3by6jYeDh0T28vkMED2uhvzmbyc8poMWRylkaqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <pavel@nabladev.com>, <claudiu.beznea@tuxon.dev>
CC: <cip-dev@lists.cip-project.org>
Subject: RE: [PATCH 6.12.y-cip] arm64: dts: renesas: r9a07g044: Add DMA
 properties to serial nodes
Thread-Topic: [PATCH 6.12.y-cip] arm64: dts: renesas: r9a07g044: Add DMA
 properties to serial nodes
Thread-Index: AQHdfeOAz//iDGlBZU+66ZJ8vJZQf7dKMMiAgABlNrA=
Date: Thu, 3 Dec 2026 01:53:15 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818CCDE1EE90DE8CA4DF7BACD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <20261126201941.1459949-1-claudiu.beznea@tuxon.dev>
 <axB2WVsQSLlhK-gH@duo.ucw.cz>
In-Reply-To: <axB2WVsQSLlhK-gH@duo.ucw.cz>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TY4PR01MB15235:EE_
x-ms-office365-filtering-correlation-id: 4071d009-8975-40f1-3003-08df50e03208
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|38070700021|10067099003|56012099006|261009223027099003|22082099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info: yf2jNigPvpwB23LXhh8bcc+2FITmbSZYubi0ggnMkDkwhpfuXrxklfyg2g9maO+0q62yfHDG2qbrBZQ9nbb7toZnat8qHhb5M/UsJIkBaA64rzoY2G3nqd0t9eWmPiDc1tShFKIX3pa5AvyKnjQuWkX2X/C0r+bJNMQnY3+aKG2MbsHIJroUT8+xU0AvK9+1YTcS6mqv7oocTFVZNurNU4T902RhKNQpYJNIIhvHi9rP8ormvVV79j0SyiutrNSzYKR9TQrMKrIm1Mlm2FRwUdcnKxQs3j1AUhfKfPR1gXfztXln6dImWFSmfSaCdxQD07foPknHgHjkEyGSXoikToryxty+YRRCWrxOZuI8U+bw1HV/SUTdLUeLEwgeeipk6fOp/szV52zOr6X2+Cxaaw0hFEI6/raTSrIBlqjdDHQs+jSkhVUrMbWc621w6vTcYYWFFF/bF6wdBb3HtUfj4Jntj3XDRbeUzId4vD6jMZgu2CYdYup07vkCvvJMT0gMtM5dwhKohced0CmQ4ffxc9TmZdX12FOMY3J1gO3+kPPNiN1o0v2hq3LzLGpitQ0LCXMHdkiH9HzSzg+0DtzQokaTQL9pCNYe8CnkxOmMifwKAAFWRLo+HXuyWI0V8jP1sMTI4Www4XyXIcvkfN2qTPhvN20tarm5JGuwa+4dmeLLJP3ckkcIHUSYr8QZ/LrETGVrq+7sYPKKtyPg7AiDOFys2K4qp3x0Z3k7HiHarfA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?dFdaRlo0cDZPVy9zMHNPQUZBY2JIQ0NickltNzBYMUYxaS9ZUGJtUEpy?=
 =?iso-2022-jp?B?bkl5OFVsZXZPcFo3bzh0SDcva1pDOSs3eU91MDl3UDE2NjNyb2VTWFZK?=
 =?iso-2022-jp?B?eVlMV1pNYllXeGJReXdMSm9CT3dQbDd5ZlJtcWRrNXRiYkdMUm9ranlI?=
 =?iso-2022-jp?B?Z1pRZ2g2ZmRManRic3RIN1VkM01hQnBEdG83RHgzT1BVVHVyMjZxR09l?=
 =?iso-2022-jp?B?c2ZSVkxWbDltZWVJbStwVW5qYk5lV3NXRDdqajFOWUhIK3YwOXkwWnpp?=
 =?iso-2022-jp?B?Y1VOQVBpdUw2eVBwbSs3ZG0zTmxkTDFnQXFqNk0yQkZYdUV4aXpUa2pv?=
 =?iso-2022-jp?B?SHlLY1pvcXdIRDVuOEhnTEkzYVBBK0RJNmFIVW5lQVVkeEMvYjZjOUdh?=
 =?iso-2022-jp?B?VnRnQXVsQ1BZRm1aZ09wTGs3SGtGdWk3QzhCY0tpMjRSbStLenNOU1NV?=
 =?iso-2022-jp?B?bHI0VGMvSEZiZkRDeFc1c3pYQ0YycTgrNnRZTlRNOTNkdFhUaXZCaURy?=
 =?iso-2022-jp?B?MWlkWlFUYXJmMXRQamh2eGZoYVV0dWxZbHRYQ2RPY09GVGNFaFJ6QUl4?=
 =?iso-2022-jp?B?VWRtQXR2SGs2dHhaYXo1bEtFTnZUck1xL0UwUDVmemxaYjJWK2JtRFg2?=
 =?iso-2022-jp?B?OUNVWlAvRXlZQTVJYkZBdFFkN1lXRHlJRjQ3TE80Sm5lbWtKQjRScThT?=
 =?iso-2022-jp?B?VWI1eEw1ekJVbjRuUEVXblFnem1sUS9ZTXRGUEFVbzI0ajVYcFkrMzkz?=
 =?iso-2022-jp?B?QTVhWkdmM3N1cHVObDFPRHVyK055OFNyRWJVbHkxd1V5dG9wM05wZWlD?=
 =?iso-2022-jp?B?ZVN4MFBQOEVORFZBOVhsbGNDVFlZdW9VV01tdGltUlBDeWYzQWthMWRH?=
 =?iso-2022-jp?B?TkdoalViekd1OGIwQzFwWDE1ZERCTVRUM0VXc2VmZkVqZzFDTlRnY0dw?=
 =?iso-2022-jp?B?MDhXZnRZRU5RcU8yTXp2MUU4d20xenhoZzFEOGNHWjlhZW51Z2hNZWxF?=
 =?iso-2022-jp?B?RFdzUS9HaERUUXFoVFZzeW03ejQ1Zms0cG80NmNYWGVMNHVNMUthcGtx?=
 =?iso-2022-jp?B?RWcrRkptbWhPRFlTYW9uOUh3dEdDT1pScTZGRFA3ZG1Yenl0R3YzQW8y?=
 =?iso-2022-jp?B?Slp3UGIxWE1sTTZLcnFzQmp6ejU5Q0hscmJNa3N5WFdXUWNLNGR1UFRZ?=
 =?iso-2022-jp?B?L0RzQ0k5OTkvbXdaRWRkUkVMNEFFNEhBaHJGbHg2eDZlcDdZZmY0QjUw?=
 =?iso-2022-jp?B?Z05EdVdWQjJCdC9pRkFrSlJZL3NBS0NKZjVJUnRpUWZHTUR4ZXFRT3RQ?=
 =?iso-2022-jp?B?UlVmMWVwZ3ZCakswMWI2NlFlYW1lODdmNE9GWGZRc0RGbWRETm1tc2tw?=
 =?iso-2022-jp?B?Vm85VHY1K3FyRXRIc2l5MkRKVEZuV0dqbHVqa3Zwek0vWitkWG44UC9E?=
 =?iso-2022-jp?B?QlNoazV5UzRXRnhta2J3Y0E0SEZadDRLeVRzdHBZWXJ6MllmT0dDTXZr?=
 =?iso-2022-jp?B?a0tESXhZY3prNlpyUk9ibFZpZnVLQURwbkxmWWlKSThSd1VHSEdkSWVo?=
 =?iso-2022-jp?B?NVk1UHFRekYzMzRiNVExdEpyTFNRTko5TG5aNmdtdkR0eFZKKzh5T3Ux?=
 =?iso-2022-jp?B?TDJVL0pwaEdCWU9ZL1V2NnlBZmpqckdPd2Z5UVBlN0YyOTh4V1dsNG5P?=
 =?iso-2022-jp?B?Nmp4MkVHSzVoTGFSanJ6SC9zdERWeHhBeG8wbnNISmdvTmVHTXdVQXJV?=
 =?iso-2022-jp?B?NWFXejRmbGhjN0l2Wks0d20rN2tEWjhvRmJ2ZTQwQWEyeXVHWCs5S3JL?=
 =?iso-2022-jp?B?WDlhSDhicGRNTlB4SUFyMEJ2UjU5dHNDaFNrb1lLU2IvY2lxSjRRbWlL?=
 =?iso-2022-jp?B?S1lyR21NdklqZEl1bDl5SjQveXVjUjFDczZXRmhGMTk5bHlsL2FCNGMy?=
 =?iso-2022-jp?B?RFB4dkVENVdUUS91Nnl5NXloV096Z2F2Q1FBU0FuOUNlak90a2pTcUJo?=
 =?iso-2022-jp?B?ZlFYeVZRN0QrS24yb0xEYUNsZHJnMFZ1THMxWmtVMzJldmhSU05kWG1r?=
 =?iso-2022-jp?B?MmpGTW16dXY4VUVSaVNwRmpEU0hUa2Q0SHhYZ3pEVTBLSGI2MklCV2FW?=
 =?iso-2022-jp?B?czV6MnBOditOWnp0UzZrRWFzb1NmQ1ZxMk5FSzhnV0dRbWpPaGk1NFlq?=
 =?iso-2022-jp?B?Y1hkb0ZmbEY4WjFtVXVKQ1F4K3Rrb3A3dFNPbkk0bTljWTBnWWpleHYz?=
 =?iso-2022-jp?B?Yk53V2xMdGdwazZPMGtnbW9nbVRvQTE4VzZUUTdLclJQakx4ZkI1NzBZ?=
 =?iso-2022-jp?B?MTFTRVZMQm9Gd3kxTTBiSVZES21zajcxVkg0dzRhS1cwQVRldDJqSklL?=
 =?iso-2022-jp?B?MGJHdHpqWG1IalF5cEJOVG1OMXg2bFBJdmU4OTRZNk5Na3lId0c4a1di?=
 =?iso-2022-jp?B?WFVhRDV4UUdDQnEvSVBaMDRVYlh1T3N2QWdZSktBMXB6cTNvbm5DbG4w?=
 =?iso-2022-jp?B?TEJPc2gzRUhlZzNXOExuL0tqUkF3SVZYMjltVlhJQkNKZjJlNE5nMTBj?=
 =?iso-2022-jp?B?M0lpRzR2TT0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GFSPEMSH0GcZn9ETr7WimA5ILvDv8S8Ou0MDzpeZvc6OQjTKTtrXo8M0X3tgnhH82NT3C2Ek887OXNnyOgZ3tcWAWd/EiGofCUW3HU3OGRGooBaWuqZmUJFQ89Xz5on6cVsd/nwgQ+PywG+A1x2LaeGdt5uT3P7tNlvRRD7j4vWl74lzoDZndrOtY6l4tL8yX7uK5zqfhN//NUGNF9yTHnzLdqRP0SWT9t/oNPa9GNT/KTEQs2czjeY4ijruzTn3kfwX8MlMHt7YaoSS7TSi4SB29BusSlaOyAdcj4I/dnw2ss9gaALJpzwngacqhKJD59ReqYOybljmldvOqRAQwg==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4071d009-8975-40f1-3003-08df50e03208
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 01:53:15.2028
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Z3VMqTJeMn0W7YOuTt961OEAa81F8ibUbPEI9pDF49nU+PSInLAnVIkCL2a7LG4ygz1Ba1OEE5XzOUUXGL8GSV9ijlor8vL5iEw7glxGYeCHXSDDm+x7ho2CpNXV7e8Q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15235
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 01:53:39 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25288

Hi,

> -----Original Message-----
> From: Pavel Machek <pavel@nabladev.com>
> Sent: Thursday, December 3, 2026 4:50 AM
> To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
> Cc: iwamatsu nobuhiro(=1B$B4d>>=1B(B =1B$B?.MN=1B(B =1B$B""#D#I#T#C!{#C#P=
#T=1B(B)
> <nobuhiro.iwamatsu.x90@mail.toshiba>; pavel@nabladev.com;
> cip-dev@lists.cip-project.org
> Subject: Re: [PATCH 6.12.y-cip] arm64: dts: renesas: r9a07g044: Add DMA
> properties to serial nodes
>=20
> Hi!
>=20
> > commit d61a35b0a3e43ea91781c41e02046b7d73fb3f1e upstream.
> >
> > Add DMA properties to the serial nodes on the RZ/G2L SoC.
>=20
> This looks okay to me.
>=20
> Reviewed-by: Pavel Machek <pavel@nabladev.com>
>=20
> I can apply it if it passes testing and there are no other comments.

Looks good to me too.
I applied this with Pavel's reviewed-by tag.

Best regards,
  Nobuhiro


