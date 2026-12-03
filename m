Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9014.1796281979161787805
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 23:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=baCofRdq;
 spf=pass (domain: siemens.com, ip: 52.101.70.22, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+h+ZswDIrtQH6wQgoaU2+TFXjmhahABBVVMeq/PK0lDSCM9dyAmvFxhUIY2yITeEVp8993rHPVuq6HZSaEiVSK5PG8RwbVu4sPNlObekwEXYLCBVco062ehHIcAhUR8corTfJnifHALB23Hd9FTnHoDDdsqR0h/hfdzQpudn8j2ByE5Vy0xfLj1qMxjJ+9INUv546fAkXa40TWTBnjspxyeWUi1/IhoPxjK4RfLVZqZa8imAv5ObXtqC/AfoiYt//5YB/zaVpIv2laKsWG8ELX/C7mYlV3rutIYgxp/FrGkDW4f8MH26BHnPpBs8qJGcXtkXfv0dFZOOoKecjcGrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LDef4TUjx/CLRcfHM+MtjeqqPyAqbWHcC7fv7ECwMGg=;
 b=cM9hNM148H9Gd5Inq6t3iE/42GOEC6mlyECylhgoF0WevX7EbonI6WInXxhngbZiJZ61Td4hB6Tyq9Q6/UXj/WW82+9sLBC0swPOzdfESUensaCBT1FpYmh6RtcHt/fto33eKy7weUyLhMnCae/QlUolPIgdktQTVINvoKFgxzs/7P+YU4Rm1k4MevO3y/rm2i6hJ+WS2Bl6ivGILrSA41ByfP9HTter/dN06Gosvb2hsWPQ+b5zQtZnctgoKrlI4nBFBuDR3v9SGCuMbjl8JxfaJONsLPE5IgtSz4EzcXylOsOXPKprIDaOGZETorrCAtd+0ns3SX0ZgroI4tsq8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LDef4TUjx/CLRcfHM+MtjeqqPyAqbWHcC7fv7ECwMGg=;
 b=baCofRdqkoTPH1V+iZsw2bWN4GrDuHch7duuYZsvhKmj7IRr7iJDW+dRv6VPr3SwqEEgG2PcO4fd7MncZxTHxxyNU7lwAFixTSJ3lDPFnU1CVFx/Z32Z6FNGilg3x0hz/HpUIa3D2FxDTjVb38D6ZmB+TjR5qwa/xHJ9WIHQ+lgTZd8Lz0UB9i8rYTG4opJYFz2fje9y+Y0Cx0RBwPT0/H2xPOPnS9PdF7lpskH8XuKGnyTURMtU46MM4fIuWw3tvi2VD9VaGzxLAWB+eHbFS5V3MGC09FjpI2seG/e1AFz3lH+PLM2HBj4FWkV5iWoFVHvwfpf+SHC7KrWNhlN6XA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by MMZPR10MB426865.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:190:37::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 07:12:55 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 07:12:54 +0000
Message-ID: <25b015f1-5f6e-4793-a63f-e598f22b5c0d@siemens.com>
Date: Thu, 3 Dec 2026 08:12:53 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: CIP IRC weekly meeting today on libera.chat
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0103.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|MMZPR10MB426865:EE_
X-MS-Office365-Filtering-Correlation-Id: f9aaa6c1-8ebf-4047-3c51-08df510cd984
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|56012099006|10067099003|261021135927099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|55112099003;
X-Microsoft-Antispam-Message-Info: DhI2YbQAx+YR5cW1/2VSdg1P7FmgG8VVrR+++7Mm+Lbm0Npkil/SwW6bwRkKR7PvDgjupXeEv51qXKX4GhuQVdhO+xr6BHhx6S9KLFaK8zn09KVDurtIhjrfe+43uZWg7J/Usgnrs38tAQDLnq34CqxSV0o1AiussB0IGnZgQOFpf1Pb1e1ZO20ButdSK6w1cs9H1aY1OAt4RyW1qQO9WwTNOefz1zlIgnt1Kr2m/xvRXFI/VQGSojbARk7nJjZYW4m42QcULtthV6uQV4GRcKaUrtdGuia0+vWe1a307GURfBdYzvOfwAXZwV6u8k1gV33CDovFrUt+ULM2q+FxmuOh+zAo44FsJNlPHnfOhMjY/lWageIC78cJg+KMvt5L7EKTemyaXrFul9qGEEw9OQ31YC+doP4xPmHQKMD8LhFRVWm7oHj2UlKgE/pA2n8UQurKli7DFestz3k9sGQVxSaO2ihDd0CSH77mmBBL33Hn4StGfLHMFAz5CfmsHXwJHuUg0yhskYW0/+QPzohgwboHfkC04VAAAxaiVUnHAdONCEBqtet+sfkWZy41riD/rDbyc1nJGmUfPiQVtInMB1LsY1WBegPHE1kZeCtIowQHJhgMcxhycbLTCXJ1NaHl
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021135927099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(55112099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bTBkcVozUTlibkJWenExZUVYV2pVeHBGR2lnVitYSnkzWnFJaWtQeGFFTXZ3?=
 =?utf-8?B?UndsNkIwem1xV21DNVJUVWcrSllrc0ZkV2twL3l0NkxpcnVEYW42Z1JmSmVt?=
 =?utf-8?B?U3hxMmpaSytBWTlKODFwSWpSR3YxdWo4NU1uakdBNnJjUEcxUWQ2OWVGdWw5?=
 =?utf-8?B?bURIdjloYXlsYW1HUyt0eC9QbGxSQWRhc3prK1J5TFNHMlVnY2ozbE9TZ1FY?=
 =?utf-8?B?U2NHVXhJZFFwbnZ5SkNaMmovYm9waWZTOEZYUjZlMHVXWDF4dVQ5eWh1Q1Qy?=
 =?utf-8?B?N29yeE13aytNTC9oZ0R2T1YyN3BWd2s3QkE0NHUvUkVWZGpSUml2V0dUSkdW?=
 =?utf-8?B?K0pPcVlHTnl3Y0hVMFdqZ09OMldXVzVTWTh6KzV4YkpGNGZJblRQTUJ5a05D?=
 =?utf-8?B?YWJmOHZPZS9BNjVOcU1ackFsWkFwbFV2NE9obGJ4WTFaNUY0UEU1eW5wQTk5?=
 =?utf-8?B?RnpobWRPUXpqMTkwSGNzb2t5ek4yRWMxVHlpdnFRYzRORDd4WnN1QlVMUFI4?=
 =?utf-8?B?WWtReEJhdWt4SmFOVzlJMnJyVWF6cjdubGtvcHdQRG9DVXNvdWw5UXR1dmlU?=
 =?utf-8?B?UG9LWUYzQ1c4WjV0QnhqVmJwRGN2UFlDTVRZOFFTNXBQdTlwaUF3NVV3WVRR?=
 =?utf-8?B?eFlZc0s5eXAwaFM3ZUlVWlVvYmw1UWVYWHBMRFh2d0ozc2E3YWJCUWoyMXU4?=
 =?utf-8?B?K0pzWDRkb2dENjlBMWNoemIxU3ZPMjRuSnVCeFVuUEdpN1ZYNTA4V0IyRXpk?=
 =?utf-8?B?NDZ1clNmN2lab21uVXNwd3Y3ZXJqU0cyd1NnRXlFN1lBM2k2SGorK2tuNFF5?=
 =?utf-8?B?M0Z0SzVIa0s3YjR2RVhuNG5TNVBlL0JrbWYybldyZ3VXdS9INUdmQ1p4c0p4?=
 =?utf-8?B?dlMvYWhNOEpjK0cxMUFmRzhKMytKWkpUNWVRSHIzaUxrWEtqOEhuQ21FUkFN?=
 =?utf-8?B?TW1zandhTHhMS2hyaFlLMW4yb3I4TXMzem1CUmJiVTVxcXBZdkhNWlFCa2Vy?=
 =?utf-8?B?dWh0TWdWbWNDNUYzZ2ZGOHlqZ0VNNHNCczlGUVhIY1ZjZ08wMnVWT3A2QTBU?=
 =?utf-8?B?bGhacXpMUFk2RkhtaWFHVFFkTXJrbldvY2VWR2JablFNcGFRdmFQSHFQaTh2?=
 =?utf-8?B?UWUwMjJ3THhrLy8zUTZoc2R0RUtMTnFQYnFucDlGTysxZU9JZS9FdDBlTUFZ?=
 =?utf-8?B?N0NCd1RHT0NKbGRYVy91aTVDejA2V3gySUNUYnJwMWJCWkRhby84bVZvOVF2?=
 =?utf-8?B?ZGNPVWR3RnFmVzFEMWJRN25CTFlNYW5YTHpYV0U0OXZrWFNpelk2Z29KZG1U?=
 =?utf-8?B?ZGZVMmduZ3pSTUFJcEtpTkZvV0Q0MExzTWpubnIzbG5hQVM4cUE0Z2luQkww?=
 =?utf-8?B?QlAvSGlDK1E2V2FOcFVNOHVjQm1oWmhtWnY1YmVTTWJubHZCZHdPaEM3YXpw?=
 =?utf-8?B?THFJWkozbHNia3BidHNSQnhRaENUY3RoRU9lY24rNHN3eGpFblRKeWRWays1?=
 =?utf-8?B?VnhzSXorYmROUGQ5ZHllNS94amhZM1p5SkdHMmRVUHVnVEFtbTB1MDRxdG12?=
 =?utf-8?B?WWRKWnlEYzNLaEFZemdQcSt1SzlNenpOaThHM2VuQ1pTTEptM2F3V25XM0Jn?=
 =?utf-8?B?NWI4VkpydW9NMXhPU2kzVGFOSDAyMkJtbXRKMzlOeWk5L1R2dGJRVGo5Vk1X?=
 =?utf-8?B?bi9IR0ttRFZ1SzhGQ3BxRVlBazg5MXJVTG5leTJXMzZhV3hHUEllY3J0eWJp?=
 =?utf-8?B?cnZUVXN2c1EvM0RHbTk2Q01XOWlaRDBOZVdKdll4aGNGbVo3dk42UGs5RllQ?=
 =?utf-8?B?aWVIV3lWd0ZValpzNmRtbmhRVmhpN1dNYURLRjlkY1ArTXZLZ0IwREJKU0tv?=
 =?utf-8?B?YXZWNFBrSkcrZENaazYxZXNUdVUweW8zZzJGSGZ2TjM5cDVrTU5wSXAvamli?=
 =?utf-8?B?NUNaM3pITVNQcHQ3THFUNzFwTHh0NEkyZk1mV0FzZTlWOGNFb2pVNDdmbmZZ?=
 =?utf-8?B?OVR5bVJEK25ZVm1GQ0gyTGd1WGVGdHZXRHlQdk5lQjF2QW15bmxmMGNzblBV?=
 =?utf-8?B?R2plRjQrNm8ybTJGRWgvRGpQUGR3bjRkM01CbDlkNUlQRFovdllORzZXSllo?=
 =?utf-8?B?TUlCZnVIZ1pVbFhGMk00dnRjUndHcm54VGV6MSt6SUFKL0xaeUVrdG94aVM2?=
 =?utf-8?B?cWtpbGpXbG44VGlZQXBPaEhaa2xQOE8wenBZS2dCTDBuWjJDNDQzdWY4NXV3?=
 =?utf-8?B?TndadHlvVkNiNGIxT3R4eVg4SGJRQkJKTjVvR0RiTkpwNldoRHU4NVREUld2?=
 =?utf-8?B?MDBzSkNGOFJQN1d6b29McmMwR0d6b3daQ1crMm9CWHNLbE0wU3pDQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9aaa6c1-8ebf-4047-3c51-08df510cd984
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:12:54.1149
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5nMH1B8TLUW1aMfFXPLya/tBzedfFGGQJ6id12JO7k5CXpAZm3B4dZjhCYx5o9ak2+CkoAbwS6Ykn5yuUniitw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB426865
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 07:13:05 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25290

Hi all,

Kindly be reminded to attend the weekly meeting through IRC to discuss
technical topics with CIP kernel today. Our channel is the following:

    irc:irc.libera.chat:6697/cip

The IRC meeting is scheduled to UTC (GMT) 12:00:

https://www.timeanddate.com/worldclock/meetingdetails.html?year=2026&month=12&day=3&hour=12&min=0&sec=0&p1=224&p2=179&p3=136&p4=37&p5=241&p6=248

USWest    USEast    UK        DE        TW        JP
04:00     07:00     12:00     13:00     20:00     21:00

Last meeting minutes:
https://ircbot.wl.linuxfoundation.org/meetings/cip/2026/11/cip.2026-11-26-12.02.log.html

* Action items
   - feedback on / additions to https://lore.kernel.org/cip-dev/av7hL4LCGQKBZa52@duo.ucw.cz [all]
* Kernel maintenance updates
* Kernel release status [*]
* Kernel testing
* AOB
   - feature backports to kernels < 6.12

Jan

[*]
Date the data is created: Thu Dec  3 07:11:41 AM UTC 2026
linux-4.4.y-cip: interval 30 day
  latest version: v4.4.302-cip116
  latest version release date: Tue Nov 17 02:52:16 PM UTC 2026
  limit date: Thu Dec 17 02:52:16 PM UTC 2026
  Status: On track
linux-4.4.y-cip-rt: interval 60 day
  latest version: v4.4.302-cip115-rt63
  latest version release date: Mon Oct  5 07:16:38 PM UTC 2026
  limit date: Fri Dec  4 07:16:38 PM UTC 2026
  Status: On track
linux-4.19.y-cip: interval 30 day
  latest version: v4.19.325-cip137
  latest version release date: Fri Nov 13 03:27:41 PM UTC 2026
  limit date: Sun Dec 13 03:27:41 PM UTC 2026
  Status: On track
linux-4.19.y-cip-rt: interval 60 day
  latest version: v4.19.325-cip137-rt51
  latest version release date: Mon Nov 16 11:18:01 AM UTC 2026
  limit date: Fri Jan 15 11:18:01 AM UTC 2027
  Status: On track
linux-5.10.y-cip: interval 30 day
  latest version: v5.10.275-cip80
  latest version release date: Wed Nov 25 05:29:13 PM UTC 2026
  limit date: Fri Dec 25 05:29:13 PM UTC 2026
  Status: On track
linux-5.10.y-cip-rt: interval 60 day
  latest version: v5.10.272-cip79-rt35
  latest version release date: Wed Nov  4 02:13:46 PM UTC 2026
  limit date: Sun Jan  3 02:13:46 PM UTC 2027
  Status: On track
linux-6.1.y-cip: interval 30 day
  latest version: v6.1.190-cip62
  latest version release date: Mon Nov  2 08:01:07 PM UTC 2026
  limit date: Wed Dec  2 08:01:07 PM UTC 2026
  Status: *Late*
linux-6.1.y-cip-rt: interval 60 day
  latest version: v6.1.189-cip61-rt32
  latest version release date: Thu Oct 15 09:34:39 AM UTC 2026
  limit date: Mon Dec 14 09:34:39 AM UTC 2026
  Status: On track
linux-6.12.y-cip: interval 15 day
  latest version: v6.12.118-cip36
  latest version release date: Thu Nov 19 10:57:54 AM UTC 2026
  limit date: Fri Dec  4 10:57:54 AM UTC 2026
  Status: On track
