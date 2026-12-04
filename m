Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.36])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7480.1796388829196305686
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 04:53:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=iaEzzHSY;
 spf=pass (domain: siemens.com, ip: 52.101.72.36, mailfrom: konrad.schwarz@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BRN80PewinLgyLeCo5ETK2qt2xwTiX01WGCuujhUVdnCz61apUrccHLstE7t4/V3LyxbT/dnLLHq03Dj2h6DoQzeW4a7un5EhyODUotKeKdP3e0s/KtOVgmLpeKVrcAAqpKBP5veEr40HkShs7it171rwqSKPBhdkxqIXrzus2dZgi3gJFK9d3hQ927d1L3syhtvuSBzdh87JVLJ/LV+fW3KDV5FpZk+Z3OIe4xi4VD3dxTJzgR3zu1e+O/W21K6LkuQ5W/cIO6jpwXhNrz6KCqvZtTvgnY/6M2KdPDi80FcbYuqOoiQLzHCAIBFjDUx4G6Sf8geiiU7Jgc1QnmWNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t6IkzaJbjLGBhiqBmlzQSP6xHhRD8myVK16XG5St3VY=;
 b=K05qV96aBM6/XfGaU6stIjnS1F/i1avJntNy+y7iUfcmgQccmt5Rwowlhdim86o1HT5i/cnL8XBntLiD+Y2HMwzRsphNN7pgxJJBAnWIcHPRCp2pEGTxmhvwvhDx1pnOqcGbr+lMFH6DqUMVpd3dM83GTCZxm4WJwDigzzJ4VTBv9MWSy/TGgvJm7A4VkCV3++LGCGn7ZfmTdTz1WDN0oiVEfKlUQQfvyBOoeDC/zuEwczmqcnB23o2cZrTP07OjKbBTqe7eSoS5KiBB8wZR+oCAzDso7UubSUwgXVQbKR/bn6JoJ5dzOHtAnCh04Cl6v75NYgN1u0/EqHpdcczsNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t6IkzaJbjLGBhiqBmlzQSP6xHhRD8myVK16XG5St3VY=;
 b=iaEzzHSY2PbqDe6Mv/7MiDQfse1jwnrQ9Qw7MSnBPB8fWJPq+lDmFbR1lQwbKnEOKYK5d6HGFCAj94GZxttz8eZQ0hAQtOdab25/qvrHUOy+32T37IWPgvTzjV7vndNkiLvBYwBtlfKYkpZnS3Yabjb7OvKYppL+GE8JvMmCMkpJRK16f35x5LMbKdQWavYTtNtfoCt6tHNdUJhV+PJ9oS23ebiOU7dCJKUOG23Bhm8BdCfHVhiOr37+VaeCi6BR3Hw2fYAJADG0l8qGzzek5xiE6ETbPD7wpdRipRSDi8mFQs1vtcIbDVH0dEfdgxhjIjwIdkHVqV21gZXEnR15jw==
Received: from AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:33c::13)
 by BESPR10MB992275.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:b10:107::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:39:37 +0000
Received: from AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7cbf:daed:245a:4e8e]) by AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7cbf:daed:245a:4e8e%6]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 12:39:37 +0000
From: "Schwarz, Konrad" <konrad.schwarz@siemens.com>
To: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>
CC: "Adithya.Balakumar@toshiba-tsip.com" <Adithya.Balakumar@toshiba-tsip.com>,
	"koshiro1.onuki@toshiba.co.jp" <koshiro1.onuki@toshiba.co.jp>, "Adler,
 Michael" <michael.adler@siemens.com>, "Moessbauer, Felix"
	<felix.moessbauer@siemens.com>
Subject: Secured SWUpdate Demo in CIP-Playground
Thread-Topic: Secured SWUpdate Demo in CIP-Playground
Thread-Index: Ad2D6eZu9jl00wbMQT2IcmyIpyUMAw==
Date: Fri, 4 Dec 2026 12:39:36 +0000
Message-ID: <AS8PR10MB46800A119908D68B3FBC7F0D8A4A2@AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM>
Accept-Language: en-US, de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=6337f386-40f8-44ef-b870-7b997c9beb1e;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-04T12:16:03Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB4680:EE_|BESPR10MB992275:EE_
x-ms-office365-filtering-correlation-id: 47b4b6b4-cd3e-4a34-a218-08df5203a832
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|18002099003|55112099003|38070700021|56012099006|260925021311599003|260925022911599003|261102123227099003|261021130227099003|261021135927099003|261022113327099003|261021123027099003|261022115727099003|261026140227099003|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: cXt4Etuq57qLnHWDXYuRshppIGpsFoZgEL/wCYJOZT8eLjZ0gRp5WV/HIkoSGULJpHFoh/VfBuq57B3g4eedR3sQvYhhtrQul9T2HY3SGUTpn2ddUVRp6c4NBGTcPE18/C4UZLz8GBeMc9oS2KTdSYwQzOuv1i1bOudodinu5t0YX9vDoKMeFaLSLB2wVMnPufEV5kuXOGUyTFHfozzgAg6PHQyqe7WYDSgQw325jaUEhfbiCCIdAmh1YHOiNZZwvTsFvC6EJpTPL5GOMbzkdBgtPPbwyrj4uM1gHVe1VROgNltNnlx3Swcq/WvssJbG6yusrh9frJsXe0jYkdpC+sO+ha0FuG11oCCsywjrYrBmaYfTDKYoYv65BXaZoDCk5t2XaaoR4UDL25DjHqK1vargHNmr4aj+yCDmHSoYDdlk7ty+GMwIjZ56SadCVZbJKZn2sTbh6mFaY6lEAcajcHy0dPpJlJizDBMtBp+nwsN6XmVlxWO8BjoQhMSlp5a+WO8cwYciPKvOCc6XXsoFbmCQpEXlrwgmjZKrQ1CdBMP8kW6ysG5PytKPjHiKanLhqAcjXOQZaCgQCubit8nVmz+gsj48ml4aUmvUyerk2YKMTuVzh+XHtRe5dw1RSlZiEFmywFo8iVP7FOZlRbsW1d548QZT9RW+/vm6Z3AyG5A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(55112099003)(38070700021)(56012099006)(260925021311599003)(260925022911599003)(261102123227099003)(261021130227099003)(261021135927099003)(261022113327099003)(261021123027099003)(261022115727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?8vDssH0c2cX49beTOpUNg3ZCY5gemRe19JADJdXj7bNNZU4D5TjicMirUs?=
 =?iso-8859-1?Q?DwkJK2+O9pmn1jC2dvJRZrielPEloODfHGpZaXUKEsIUOBwVcHoYUX457q?=
 =?iso-8859-1?Q?vgzcRiKsufNsg1oBHFX6BAQxRYYdqp4KamF38OhnpMpgviNj/uhn4JPwiU?=
 =?iso-8859-1?Q?by9AXU71O4GwdES/qgpkT8ixsO1FZvaYWwzyIFpf0eLx8jwQfH9gu7+JCO?=
 =?iso-8859-1?Q?UQCH5qJF0Y/sUtfRZQM+5xrmSyTTAi7CxVZUj5w8CCS1Gnjc4jxpRj02iT?=
 =?iso-8859-1?Q?Ks/14FrQ7ZP6m6h6IdbA1ISi6TU61yH8rIsoAYqN+MPb+OOQp0OuWf6p/r?=
 =?iso-8859-1?Q?gLK5CKduBbNb8Lx0M1reqYDv5MBKgHYnH8qiu1DW4Q4slFJN0afggOrbIy?=
 =?iso-8859-1?Q?EbEHuiUDkiCcoplkhBq61nnU4edM+tTCeKrL2nWtObbfW9Vlm/ZGtA3up+?=
 =?iso-8859-1?Q?JBbjRw7Z40ZMUsHPtztUu328+CpqpTMxChT/UZXq7UE/gmX2c+uaNvFn11?=
 =?iso-8859-1?Q?aabJ28VDaNPg47T1T/8brhQBiCGkfxjiaAmvRsmmA8lprAqNEzl/oud0k8?=
 =?iso-8859-1?Q?naKsBZnG/riIZ8OIAFPRqUubqzSvwGbNSsl4encBxLAHyCTncXix06A1sH?=
 =?iso-8859-1?Q?fi5f9nYy+OIJojRh8axpF254xnQS5QUo4Lb4EHtO+Eta+SbGlzsVidAVI6?=
 =?iso-8859-1?Q?YCWTAwE7ukneDrreBFZW3oADeA/yb2UFeyL4U15q1QDAP6lnZKBjMU/EAd?=
 =?iso-8859-1?Q?CugZnFDjQV8zU1y9ghtjcQAc5vqukrFfzfy/qOZMy9WD4lt9rkrKfPpnX+?=
 =?iso-8859-1?Q?I5X9wlCgaS2DK1M9Dx4L5GQc3jZZRFNMJUWq+onF+NFIgT3Fq7l/ZhL6eP?=
 =?iso-8859-1?Q?oyAeFhFXQj6KIupPM71s4EoYtVynJQ0u0Sq5RXs5y8g2ZNJ17xg1JFptEJ?=
 =?iso-8859-1?Q?DmI5cIj0pOCLomVYh7CDWseotwdab5SawuRFs1HzRWwTq/J16rFweRBUqz?=
 =?iso-8859-1?Q?8Ln1fmik80xokHHAvcRkna7C8uuRA6vhJTPjqTUaQB8BsYCdgqgaWwdE3/?=
 =?iso-8859-1?Q?6cSW4eXW2/sXQCVn0P5iQVoPznMuiElD/gd2sBA5MZbha1Bv1/Az6zkN8q?=
 =?iso-8859-1?Q?25vwyyiDE2vz9BOfYCGBHm1TU9HU0KmKm7U4eQ36+A/TvulEcYZrcwGHF3?=
 =?iso-8859-1?Q?Gf5ErLHhrPhh4HJ+8QHf439um3tBs3S3vh0MDIywcGOcLNPzyiwoKg8fny?=
 =?iso-8859-1?Q?auovtq2HEijI5P9xHuqeqrt3EqlG4osMsIgkoXLGXhiv3Kb2Zs0xvtH+VG?=
 =?iso-8859-1?Q?snAJgqGrLCPCjatod+e85Hm2/rC3mf6qEYu/vQvzew/X0Uw1DBRpGte5Lf?=
 =?iso-8859-1?Q?k7+FBLFgi1YCcNSzBomsuCdCjoNgFcruHMdagTYt8h0q/rpkkzan53prgQ?=
 =?iso-8859-1?Q?gev5mbJnYm1n4CmUnwZWyPp9NGvpl6o0hjoVUDrzY/c51Pksm/P+857mVh?=
 =?iso-8859-1?Q?SJK9jbZPybVtELFXFdCZNflnjnkeQNd2frQqfyeV+srrMrD1eQVXtnNKMc?=
 =?iso-8859-1?Q?rKiJFb0y0rwYNJQnvrqTLoTgj5CEoYdEKMLQ5sgTAnZbfgdCA/dPt0A8Zh?=
 =?iso-8859-1?Q?Qpsf3j1gGENtFrk9wDwE721IwJ1hEReIcfrPOuvTCR0ghSFXhuwOi2nG1w?=
 =?iso-8859-1?Q?j9fp2BEaLq8OEwD1jt8/g1uRBbX0+XsO+/p5JazWVs504XioTrrR7yDB41?=
 =?iso-8859-1?Q?UZGHDV2fKTcpyhdNP+7GIUfb6Xl22pBYgEf1tVDuW6THYmwjEHwFo4XRoT?=
 =?iso-8859-1?Q?+UcP4VxGbw=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB4680.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 47b4b6b4-cd3e-4a34-a218-08df5203a832
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 12:39:37.0130
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SPVYT0ymjz1WWddetpeLJDGRHAhm6QW9lHWbdJT8Osj5M7JkEsVvn1bxE//TRbr7q0kKS5tm8FcGc2N723qLEyx1MQbxUtohyazJQQdghk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR10MB992275
Content-Language: en-US
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 15:35:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25310

Hello,

At Siemens, we've been working on making wfx/SWUpdate interoperate in an en=
vironment secured by OAuth2/OIDC.

Michael Adler, the author of wfx, has created a deployment architecture cen=
tered on an Nginx server, which is used as a reverse proxy to filter access=
 to wfx based on OIDC tokens. I've extended SWUpdate to support the HTTP au=
thentication framework, i.e., the WWW-Authenticate and Authorization header=
s, using an external credential helper that can, e.g., refresh tokens if ne=
eded.

We would like to showcase this in the cip-playground (https://gitlab.com/ci=
p-playground), parallel to the existing sw-update-demo, e.g., with project =
name sw-update-secure-deployment-demo.

Is this possible?


With best regards,
Konrad Schwarz

Siemens AG
Foundational Technologies
Research & Predevelopment
Open Source Embedded Systems
FT RPD CPC OES-DE
Friedrich-Ludwig-Bauer-Str. 3
85748 Garching, GERMANY
Phone: +49 89 7805 22579
Fax.: +49 89 636 33045
Mobile: +49 1522 8864636
mailto:konrad.schwarz@siemens.com
www.siemens.com

Siemens Aktiengesellschaft: Chairman of the Supervisory Board: Jim Hagemann=
 Snabe; Managing Board: Roland Busch, Chairman, President and Chief Executi=
ve Officer; Veronika Bienert, Peter K=C3=B6rte, Cedrik Neike, Judith Wiese;=
 Registered offices: Berlin and Munich, Germany; Commercial registries: Ber=
lin-Charlottenburg, HRB 12300, Munich, HRB 6684; WEEE-Reg.-No. DE 23691322

