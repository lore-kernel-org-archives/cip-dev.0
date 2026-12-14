Received: from TYPPR03CU001.outbound.protection.outlook.com (TYPPR03CU001.outbound.protection.outlook.com [52.101.126.5])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.82589.1797273943040285282
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 10:45:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=F9jS36pI;
 spf=pass (domain: siemens.com, ip: 52.101.126.5, mailfrom: gouravsingh@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iVqzWtkGOQcuVSiHRxg/eQHvaeZGj8NoJYtjLWBkePo3FGNbvQzHuHz8HNxBc9BL1FGNjiMPNKXxELIBUyGhPE0+m3C74cNCZ75Z0U9aYM63jH3J2BJgXvKMNIIaBaqnvccfFZ5VUoJU0DWB70mDrx2AxbBHA+OpQvmf++uy7okPdxrlnB4kjiLAUdpcDK+CWdRE6WWcQut+fdYTgIXGaCcc6wXQZjwjVNkGhqxwbei1/nhXvRlz1f7dAzQQCiUVWkx7nYfmf8eYOJXwAbxSRqdDkAVA5OERZv4C1hsQR1/pzh1rYSefdLJtZxQTtrYhr4tDDW0xCAjQTr50KQ7hFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RSucruLN/L3jvEQsTqR+h/DANB15JqthYlobAMC1q6I=;
 b=BCCw13HzesyCAGMVLvZEcO1PaTlDkP9c4+fengKJC8+kvih5BjcnP1uVitx1umJ9ANLk3MqvJeMHGtL8EUqXD1e5p66cSJrzhx31Zv0mB+RgvvVQZG0fdqRszSNQslKXAcX549vpkUOJY7NxDVjQejDzQQp+0cpp1RvwKgYreXwhzQCR62hdiUwXnrVrPWSZDP5frtjQxpUyboH7SLapOIkNAbXI2oZOlcOZodyb67n6BRC+XXZXiYjkgSrvXtg5KmQYd66YSM8hgsfKuhvXKy2fS6xqlmFLll7KSn0V++uWpSzG0x3Cdg13VUJvxnj9OPG//eQil16JTrt16v02Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RSucruLN/L3jvEQsTqR+h/DANB15JqthYlobAMC1q6I=;
 b=F9jS36pIFXQPgqwCrtvoF3RMhH4+zLyxo49VQt9JslM9BL8DLGk/YH0d96+IED0tekFYJ1pw9dRYxVF6M/jm7zmgzysvHFykoYmkwtoijBbC20gHOXBA8eNDTLhiHrqoK1gpRtQGzaxXzXaf5Op5U85dva0RLnpvcW1zy1gtb0EF+8thc9XLi9IrEhRUwMp+O/WtA6KVnvt2uOmoMOb6Gt9tws4ovljD8UFrADMLAP4fJ5QF4gzvk4FvcGMNyMKYwoQVnzcaWzg1sxV3QRYtKoZoFMFQG2/OLqr6HdHmFAHTpWAvMyuCqYjxeN8WsIwxuaPx/rFQCEyObIlyBxGyOQ==
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 (2603:1096:820:85::12) by TYQPR06MB8120.apcprd06.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 18:45:37 +0000
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d]) by KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d%6]) with mapi id 15.21.0731.005; Mon, 14 Dec 2026
 18:45:36 +0000
From: "Singh, Gourav" <gouravsingh@siemens.com>
To: "Kiszka, Jan" <jan.kiszka@siemens.com>, "cip-dev@lists.cip-project.org"
	<cip-dev@lists.cip-project.org>
CC: "shivanand.kunijadar.v45@mail.toshiba"
	<shivanand.kunijadar.v45@mail.toshiba>
Subject: RE: [isar-cip-core][PATCH v2 1/2] security-customizations: Move
 ClientAlive settings to ssh-hardening.conf
Thread-Topic: [isar-cip-core][PATCH v2 1/2] security-customizations: Move
 ClientAlive settings to ssh-hardening.conf
Thread-Index: AQHdi7KiqU7phZhztEmZPY+gsbDf1rdchreAgABB9cA=
Date: Mon, 14 Dec 2026 18:45:36 +0000
Message-ID: <KL1PR0601MB46976D5DDC8F65B793B9B5FABC502@KL1PR0601MB4697.apcprd06.prod.outlook.com>
References: <20261214100504.522254-1-gouravsingh@siemens.com>
 <e2975cee-1c67-4477-9122-5a064b588089@siemens.com>
In-Reply-To: <e2975cee-1c67-4477-9122-5a064b588089@siemens.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=85f76157-3478-4d69-9166-1c94807670f4;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-14T17:24:55Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: KL1PR0601MB4697:EE_|TYQPR06MB8120:EE_
x-ms-publictraffictype: Email
client-request-id: d87a18fb-aabf-412f-af0b-d4f3487f03e1
request-id: be1fe9d8-bcb5-4bf8-f702-08df5a12712f
x-ms-office365-filtering-correlation-id: be1fe9d8-bcb5-4bf8-f702-08df5a12712f
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|55112099003|38070700021|22082099003|10067099003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|261102123227099003|261028144727099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: QUfDSgouz/mSGaUnhQdsWIvvlCuGgadLeymk8KnegPCuH6tKpL8Kce/mta9V+TjwaBp1rYB5aC+NMmbs173yIrzh1Spk5eNWTySQd9g4ZRKVJgJ/BxTxzubpx4UL7ICwQ3VWLRxjTzx8IdABJquPUJhEGPbKcn3raMD0aLSIyPiaGmzxCQSvuecvUdZuYO6GzJptadr2S9URJdPM/PSH651uPTs6HauRaoJvXMbf0YQgjpWfFAM28EBr+017w2+ihhFD5WXCM+fZ/xMsJrGdjNc7phjiApoSgApO8D0Is66ystOPC1649LwiWJtXr0bmo1CNQmHMjlfpt91FY6+jQXpfJx3JLGnmYPsEJM7CtGsiFEHFGBWJYO9ATLudT12J1iV+NULeaXwL9t+XUSskYz9mUyMiGfuOo3WZDGbxu83NieKMH62pjc+OyiSCVICYufgUB75NEq1+8VKloXkxmt9oVUtNpg9C4btAdVJ2854q6KFVN83UCk4tgmSc0m3poLFZWRFGdpiwG8xZh2Jy/uut0Rg5LothftNs8mQfcRVvPciYKNCqUxOGF2ko5acHq1vmbTIv+1ZGYD2x8Ix2jyG60s71ip9lOSAbvoTZP5Mp0ASQh6giSt7oGeFEgXyjBn50tix8HHtRXvTunZuuXFt39jxvJQSNR9czkRxAEaFQCulluKkafp4IS2CVldRxr0gOU634ajRIOCass9MH7MfMNHpJDNf75byLI5NJkF4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(55112099003)(38070700021)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eVU4MjVzZ1dwMTFZb2xNb2NhQXlvRFdPYy9uVFBGMnJMRndEWU5zL211TzdJ?=
 =?utf-8?B?VWx2RGlVdEY1clJVaExQaWFhYm5WdVVUV2dIRGZKUHhWQ2d4bjRQSlI4RFZo?=
 =?utf-8?B?QUtFaFh1VzhhUThxWWo5bEJmUWpTUlUvOTFRNEp3K2xOSkwxbUlqV1pPODEr?=
 =?utf-8?B?VDU5bXN6aUtkVmgweEdibERXSkdJY3FkWC81WmV2TzA4NmpGeXhndmdmNkZG?=
 =?utf-8?B?Q2dINm8xakoydjk1MHdpNysxWGxQb1FwN1g1MFBUY1IxMFd3Rkc5Z0tQdU8y?=
 =?utf-8?B?b1VuQlVQSlhHcjhDeTZaTngrR2RuM3BYUXQzajJGanhydzgwUnN1WSs2MUV4?=
 =?utf-8?B?Rm9jY1h0cUdWQ3NMQUdwUmZLOEx2cFJlSUVFVEg1YUdJeVUvbWNTWjdQWllF?=
 =?utf-8?B?Tyt1Z2h6NElDbU4vK24zZXFBSytiZjZMOFFDajJTdkFOS1BBVEdJRWh1em0x?=
 =?utf-8?B?cEJDbWNnaTZiKzlRSCtvVDYwVUVaVGtEVThzVDBWdWNsT05sck11ZlJGMTRU?=
 =?utf-8?B?QnU1S3FJWlNHWXdPS0Y2MVp5Y1VkTlFWWG40cURzN1l2Q05zS2Y0d004aUtx?=
 =?utf-8?B?amVXT0d0cm83bEhCdFpFRmg3cFNGTER1MVBSRW5xQm1abXB1aFRnODc2Q3k2?=
 =?utf-8?B?dW44VUNpMXhMUi9rTUZNS2ZCMVo0U0xxM095OXhvaHphM1J6WEV2UG5XS1hF?=
 =?utf-8?B?aGNMUngxN0tzZW04NnRpa0FsS2ZBaWZyS0lXKzdON2pvWmVUS2FOdmlQdmsz?=
 =?utf-8?B?bzBiSnVscTFFdHBpS3R1djVTa085NTZOVUlNaFFjdy8xaSswM0J2WkJla3Nh?=
 =?utf-8?B?ckJ3dlhqV2YyUmQxMnFCM2NCaW9ERGhWWmNhajd4c0Qycm9iaGJrOGVMbkI3?=
 =?utf-8?B?V3ZLZG16Qml0Y1dqMktrNG11Nlh5Zk94cGRyaTdscXhFNjUwSkxlZmN2OEVh?=
 =?utf-8?B?bE5sUEMzaEJyOGE3UitEVFZXZHpGU2EzR2VCVVZUeVJneEx5bDNldFJ2eU42?=
 =?utf-8?B?TkxkeUkyekM5b0tNajNjdGpKWXR5ZDc2eTFvUkoyY01LZy9aQ2VjK1ZiZ0NR?=
 =?utf-8?B?SWdIai9rV3RuY2kwSjZkeGRROXJycnhQQUF1M2RkQllHZklhT0p3dzVYc1l5?=
 =?utf-8?B?ZWVTMFJZNlZORWFKeEJObW1EUVFrVnNJR1NCTlNJNmpXRG1oREh1M1VTNlpn?=
 =?utf-8?B?Sk84eTBGbGlZcmFZZGpBd20xYXBWdGFCMFhmejJQaU1uOVJxUFNaVzc2eXRl?=
 =?utf-8?B?SEdpbUppZmZxWFM5Z2VMUWs1aGxoZk43K2UwVFcxbDRlQXFZM1pSTnBQTDlG?=
 =?utf-8?B?bDZJNzRlb0EzNEJwc1dGVlZyZE1IdnprOFdJd3dMeld6OHd6UWE0N0oyeDFL?=
 =?utf-8?B?NTVhOUtBU0l1OCt2WmlBL2FtVXF6bEoyd3VxZU5qeHoxQzZwcUY4T2Q0d01J?=
 =?utf-8?B?L2FFT1JrTnU0aDE3QUlTTVI3WU9uTDc2enUvRm1ST1ZJeE5XckpyQ2hpazVm?=
 =?utf-8?B?clZqYnNGTkgybEIyZDhPVW9obG5MaVd2TVVJaysxLzJRTHhHdnVZaU9qNWlW?=
 =?utf-8?B?ejM3T1B5MUorc3ZvK1EycTF0N2tsc1lTTU9nWVdaU0FsMjIyb05TQllNSDZm?=
 =?utf-8?B?TDcwR3Y0bVpISng3L282ek91KzZxZkwrVklyYWxCTU9UOE1oYjRWaXRVWG01?=
 =?utf-8?B?NWQxK20vTGpOaUh3U2hWRDh0UnoySnlBazluU0l5VkhFcUI2TVFtTmM3MW5h?=
 =?utf-8?B?SUxtejJtdnhrWHltQkFvdElLYUx6ZzZSZ0EwczAycnlkanFRV003eEc4dlRY?=
 =?utf-8?B?UFovMkh3UmgvZ0JSb0xDMGEzSGUyV2d2VVBrSlk0N2NQaitsNzZPQlFEYzVJ?=
 =?utf-8?B?UjdTbUZzVzNOdmRJN1B1c05HMVRXUTFDMFE4RFNyeUVMWVd0SFBwNHZ3TXF4?=
 =?utf-8?B?VzJXTWhuZUVIWTNXVjNObXVuZWRnSXdRc0tXa3VVTDhhMWRXSTJCTW1uM1Q2?=
 =?utf-8?B?NStDZ284U2ZBbWZTZGJkVjJKWUJ6Vkd1ekVlZGN4Q21Bc3ZpdGVGcWZYS1ZT?=
 =?utf-8?B?clprTzZyc3NFdDdCTmNCa2o0cm1kUWlKMWFPWnFreGozOHZaU1IyaGxVendE?=
 =?utf-8?B?ZzhuMHhRM1FZSmVwdVNoZHYxd3BDWENtczkvci9YeXdtYng1b0tQemxEY09J?=
 =?utf-8?B?bURYNStiUDRRbnJrbEJ2QnpNRDhVUU9oSHd0b3Y1YWdaNUZGS2U3NU1MOGVY?=
 =?utf-8?B?RVQ2cVowMmU1LzAyOURVbTU1anovVUZZbmMvZTg2eEVwVm92TGxRY3BGYUp1?=
 =?utf-8?B?ZDNDcmJuTE8yanpxbjFCbjZsSG0zaDJRVitESVZ6LzJFUXZncVMvUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB4697.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be1fe9d8-bcb5-4bf8-f702-08df5a12712f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 18:45:36.4160
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2jrj01S8JZPbiKTdoc1qA8/zjnIBhyFiEa3GQGUtUTsxUdYEo7EZU8rVi+4ULoAbWH8QI+V5hdEPmBRH9MLUDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYQPR06MB8120
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 18:45:46 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25390

SGkgSmFuLA0KDQpUaGFua3MgZm9yIGNhdGNoaW5nIHRoYXQhIEkgaGFkIHNwbGl0IHRoZSBjaGFu
Z2UgYWNyb3NzIHR3byBjb21taXRzIGFuZCBhY2NpZGVudGFsbHkgbGVmdCB0aGUgcmVtb3ZhbCBp
biB0aGUgc2Vjb25kIG9uZS4NCg0KVG8ga2VlcCB0aGUgY2hhbmdlIGF0b21pYyBhbmQgY2xlYW4s
IEkgaGF2ZSBzcXVhc2hlZCBldmVyeXRoaW5nIGludG8gYSBzaW5nbGUgY29tbWl0OiBtb3Zpbmcg
Q2xpZW50QWxpdmUqIHRvIHNzaC1oYXJkZW5pbmcuY29uZiBhbmQgc2V0dGluZyBDaGFubmVsVGlt
ZW91dCBpbiBzc2gtcmVtb3RlLXNlc3Npb24tdGVybS5jb25mLg0KDQpJIGhhdmUgc3VibWl0dGVk
IHRoaXMgYXMgUEFUQ0ggdjMuDQoNClRoYW5rcywNCkdvdXJhdg0KDQotLS0tLU9yaWdpbmFsIE1l
c3NhZ2UtLS0tLQ0KRnJvbTogS2lzemthLCBKYW4gKEZUIFJQRCBDUEMpIDxqYW4ua2lzemthQHNp
ZW1lbnMuY29tPiANClNlbnQ6IDE0IERlY2VtYmVyIDIwMjYgMTg6NTkNClRvOiBTaW5naCwgR291
cmF2IChGVCBGRFMgQ0VTIExYIFBCVSAyKSA8Z291cmF2c2luZ2hAc2llbWVucy5jb20+OyBjaXAt
ZGV2QGxpc3RzLmNpcC1wcm9qZWN0Lm9yZw0KQ2M6IHNoaXZhbmFuZC5rdW5pamFkYXIudjQ1QG1h
aWwudG9zaGliYQ0KU3ViamVjdDogUmU6IFtpc2FyLWNpcC1jb3JlXVtQQVRDSCB2MiAxLzJdIHNl
Y3VyaXR5LWN1c3RvbWl6YXRpb25zOiBNb3ZlIENsaWVudEFsaXZlIHNldHRpbmdzIHRvIHNzaC1o
YXJkZW5pbmcuY29uZg0KDQpPbiAxNC4xMi4yNiAxMTowNSwgR291cmF2IFNpbmdoIHdyb3RlOg0K
PiBDbGllbnRBbGl2ZUludGVydmFsIGFuZCBDbGllbnRBbGl2ZUNvdW50TWF4IGFyZSB1c2VkIGZv
ciBkZWFkLXBlZXIgYW5kIA0KPiBjb25uZWN0aW9uLWhlYWx0aCBtb25pdG9yaW5nIHJhdGhlciB0
aGFuIHVzZXIgaW5hY3Rpdml0eSB0aW1lb3V0Lg0KPiBNb3ZlIHRoZXNlIHNldHRpbmdzIHRvIHNz
aC1oYXJkZW5pbmcuY29uZiB3aGVyZSBvdGhlciBTU0ggaGFyZGVuaW5nIA0KPiBvcHRpb25zIHJl
c2lkZS4NCj4gDQoNCiJNb3ZlIj8gV2hlcmUgaXMgaXQgcmVtb3ZlZCBmcm9tPyBBcmUgeW91IG1p
c3NpbmcgYSBodW5rPw0KDQpKYW4NCg0KPiBTaWduZWQtb2ZmLWJ5OiBHb3VyYXYgU2luZ2ggPGdv
dXJhdnNpbmdoQHNpZW1lbnMuY29tPg0KPiAtLS0NCj4gIHJlY2lwZXMtY29yZS9zZWN1cml0eS1j
dXN0b21pemF0aW9ucy9maWxlcy9zc2gtaGFyZGVuaW5nLmNvbmYgfCA0IA0KPiArKysrDQo+ICAx
IGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IA0KPiBhL3Jl
Y2lwZXMtY29yZS9zZWN1cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtaGFyZGVuaW5nLmNv
bmYgDQo+IGIvcmVjaXBlcy1jb3JlL3NlY3VyaXR5LWN1c3RvbWl6YXRpb25zL2ZpbGVzL3NzaC1o
YXJkZW5pbmcuY29uZg0KPiBpbmRleCAzNjk5MzcwLi41ZTQxZTFiIDEwMDY0NA0KPiAtLS0gYS9y
ZWNpcGVzLWNvcmUvc2VjdXJpdHktY3VzdG9taXphdGlvbnMvZmlsZXMvc3NoLWhhcmRlbmluZy5j
b25mDQo+ICsrKyBiL3JlY2lwZXMtY29yZS9zZWN1cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9z
c2gtaGFyZGVuaW5nLmNvbmYNCj4gQEAgLTgsMyArOCw3IEBAIE1heFNlc3Npb25zIDINCj4gIFgx
MUZvcndhcmRpbmcgbm8NCj4gIEFsbG93QWdlbnRGb3J3YXJkaW5nIG5vDQo+ICBBbGxvd1RjcEZv
cndhcmRpbmcgbm8NCj4gKw0KPiArIyBEZXRlY3QgZGVhZC91bnJlc3BvbnNpdmUgU1NIIGNsaWVu
dHMgQ2xpZW50QWxpdmVJbnRlcnZhbCAxMjAgDQo+ICtDbGllbnRBbGl2ZUNvdW50TWF4IDANCj4g
LS0NCj4gMi4zOS41DQo+IA0KDQoNCi0tDQpTaWVtZW5zIEFHLCBGb3VuZGF0aW9uYWwgVGVjaG5v
bG9naWVzDQpMaW51eCBFeHBlcnQgQ2VudGVyDQo=
