Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.506.1796924542705423717
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:42:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=RpexhW2u;
 spf=pass (domain: siemens.com, ip: 52.101.83.22, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2HGUBBba8ixkegFPMIAH37QteMHHrE03CxeHcC9DliGMf4MfL26FCwyevLb1g+By/w+14toORoQ0/OeICeFvxxt5iAsNu95Jo93OOER2APxNG5ZyoGDvO2J0O2huYU0BLz3GJcvRqAJBJeV+ihORVTehbDc8EhhIBJdFCEYQtS3Ypj2NtXl1pzp/LHpb4soZzGPna7Kx2YxDXVhVBzaywfn7CMOd5c1REUC4Q7qJgxDHrntvtCs5AX2bnpzkK9zE3vAhR54rxDpexAgFmYxCt5hV+kvm0FrzcS9Zd2jbtr7pb4ECxW6nrQfdOcuDS4pLyjyPmV4ay25YpSM7t4Egg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j+MO1+ZQtU6e8QZPPu7pMrkHPctXQG5z9x8qFeOPFxU=;
 b=VQJE6bYh/MpLwDA+Um/7H6MERTMb6qM0uCiIT/FsFPT2/nehrpxRiZwexLV2tNeCJEMvQxzqA1OcETqEODJ5b7WAC0JxVtzHK5Cu/bsDAv5Erd0q2FbX4si4KM8PfzRBrtUaHSJozxyVGixd4VQBO8VMghZur5IEPZgikKWpOXc7Bf8BsP2diYnE6pS1fOWMNVKRcImMKcbdrL7U39hkG8/bVPdimTjZ2iK0A5qky0V5181GMlp4+E1r9lxLuOXIboGtQE5BxN4eZOTranEYjhiYGFC3+x2aV1aos2l1O+kQTOmJlAC9vymESrJ0NltZaHKLOswD7e/Rb0VBGiGccg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j+MO1+ZQtU6e8QZPPu7pMrkHPctXQG5z9x8qFeOPFxU=;
 b=RpexhW2uRCs7w/ToJBb8a6wKUXMtuprEOc+4t9H7p5yfj+3KS7cXGU1W/flXgX3BGIE758Isj0/5M7cUvH///0d4S3AtzhDUQO/Iy/oh2rWSMAmnGnSRPntJIaOo5IVR41ukz5PA2DmBh+qYMUkRzTimt92YZHmxhwpmO7jnqkHOb/lln8Q08CbUg/UjECrW+8ivi+di7AQk2U1cFCs9tIl9TJH/PVgiKg5lVPfNyiOwHqhoADBVKb5DDF0cb0Zm13/8pXRC988up86lJT2lqXO5xxAr7vUNxc9Ih3L6yqUHKm8HPXg4OKaXu9z4eP4E8v8+UpDHzADH4VrJKwOmog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PR3PR10MB3803.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 17:42:19 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:42:19 +0000
Message-ID: <34216087-e917-4b6f-b895-01406cafc8cb@siemens.com>
Date: Thu, 10 Dec 2026 18:42:14 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
To: cip-dev <cip-dev@lists.cip-project.org>
Subject: [isar-cip-core] End-of-the-year release
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0044.namprd04.prod.outlook.com
 (2603:10b6:610:77::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PR3PR10MB3803:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a9e46d3-7fed-412c-9642-99c4ae174ab5
request-id: f8a592a0-60db-4071-db5d-08df56e4f00a
X-MS-Office365-Filtering-Correlation-Id: f8a592a0-60db-4071-db5d-08df56e4f00a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|56012099006|6133799003|55112099003|18002099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 2ArlUrWeyjjtrCFzPdzNSQDKhocx4MkMLWmu+r5bjSQPFKdMe0JYqGl3/Q0g4vHClxF/iKwtRNmNvJD7RBOz1j022bK82sQM8Z1dBwDnfyHJcCL8+POHdyrehC9FDh2tiXqdVqbRxujDSUHj1kWFud1qppms7p0NdxGWl53/g0TRu+UCWkFj0QVY5cG/6+erHu1G61hUd1zMbQ3DihRBED4JgZhrv5mWQN2LRKnBozvc3IUcfGsB/sl7fUi27RlqP3LyL6+/jy6gy8iCwUmYaqSWSHvCoYh2WVq61zD9DqJFq2DTnQM1dQAirL5E/wWwkMgEVwSYOAneQwgYDj+11aLlamy/2M51mDFr4KPJpipKw1pLE+BFv2HDsrX7wRQGA+EBJd/L/Ga/1YgiLTWECkHT+WeR1m1MFiQmeo6LPPVorL9mATMltiZwJfGuc9WZ5gl9edOLSxlAY8ptwMLzTcHAsCH7miHYGFh4SKcDC+VAYn+yDgMR1RONADrt/qi81PyOWEiOqVGYFGnVMemP0CaUpWNwyJD1XqNr84US6p2FDMBSWMEWiJIEBnW0bPcQI9yQeEaX1VLs2zG4Yas0tQaiecxeeWuoNKSAiUDdsW4Nd6wL+MRLDTeEuxDeY7sfNClPIH3boQCOaUwuFyNB/HvWOxCW+xIn4m0WxRhnY54=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(55112099003)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MVNBYkpwL3UyL3o0c2FKRnl1QVlsejJZZHFIOU16Q28zSVZONVFKR2o0cG5C?=
 =?utf-8?B?dWRWZTJXRXZqdWcxU25OYTBrMlBWV3h4VURBM0dWamtTQk5qa1VjLzFiQW9Q?=
 =?utf-8?B?YU5hWmc2RWNxcmFuWlhNeHZmMTd3WEFiay9OTS8vczZJcGVlSmtaTGJEdWV2?=
 =?utf-8?B?alFSTVdzcjFJSjcrR3dCSXlkL0dIUjZUN3NXb2tSRFp5RDllTENPcWg3WUlr?=
 =?utf-8?B?UzlwVDI0dnhHOW51ZDh0V2NybHBxNG9CYVBuM0pZVW9Zc0RBS3diRURzelpH?=
 =?utf-8?B?QUptMGNiaEFWRFZpcnVpV2dEQ04wN1kzMzNNWk5UN0txek9qTDhUd1dMM2FJ?=
 =?utf-8?B?d0FXMVpzMWtCQ054RFhOSmdhbDlWTlFIcXhZZWo5dFRzeDZMU3Ewb2lzZ1JJ?=
 =?utf-8?B?WExHbmk0QXQ5WSt4N2pVam55SlA3NFhUME5TaEVrc1VLNFUySk9iOGNhUG90?=
 =?utf-8?B?cU91c1FZRFRLK0gra2JvVGFUK0p0eEhVVHVibU9JUzEzQ1ZqMGNlcnhSaTJO?=
 =?utf-8?B?KysxVFFBTHZUMTB5d3k1M1hKVGtlQ0g3Sm91c1NVbU9aL215NVlaNUhmK3h4?=
 =?utf-8?B?bkx2S0xCalBSQUw4bCszTmNJSEFDdUJoSjY0RGdYd1A2ZVpzODlkaVlyVDh4?=
 =?utf-8?B?Y20rN2VhZWpHYS9JS0ROdkQ3MnhlWXVuOXQ1d05vMDBKWTBlUUZ4R29GSVF5?=
 =?utf-8?B?cS9iVnpHcUp1aEFzZEZyN3lDcTBtcWVaRVVQazZPeVRPdzhoVHRmSzRaZXdH?=
 =?utf-8?B?c08zRTlQQks5OEtydTBLTFR2TlhDcjhub3dvRTZaaS94VGZQaUtmbHU1L0JJ?=
 =?utf-8?B?L3FvWlBBRWxlS2FMUWRsSnU2dWhVODRTWlN0UW9sR09ZeWJhTnhEMHA2SGtL?=
 =?utf-8?B?eHpzaDVzejh0azRYUHZrZ0hUWHZiWkxIa0YzWUhMS00wa2o5T3JRSVVlR2RU?=
 =?utf-8?B?TFZUSnRMRXZqSUpJajRHWG03SDRhMVhsenp0L3BmbG5ONkdCNHUyRTQ3WVFE?=
 =?utf-8?B?V3JMc0JZU1VlV1ozWGFsNStudXR5QWpQVDNnSFQ5Zm5weVZXL1oyQlo0S3Ri?=
 =?utf-8?B?UnJVeEhrL21VSnd4d3VhUEtSVzd0d01HWmlINjlSMzZ5U1cveFZGUytMTzFH?=
 =?utf-8?B?OVQrYjNXRG1VZGU4ZlVvekpjNGhuMFdKOStVazRZa0hLdlJoMURFQklsMm0y?=
 =?utf-8?B?dGgxQnlhNndMejNpYk9sZVZMWnVQdnJTQWVuSEQweUwrUW5oYTEwNXEvK0wy?=
 =?utf-8?B?ekhHTWVSYnNkM3BxNW9GeWhwWEZjZnBEZFhEMW9vd0tSbE5XUi9jUVhtL1h2?=
 =?utf-8?B?UW5WRkNKUU5DZG0wa0tFbEJ1cVFxNDZMQU5PK0IyUTBlRnlJeHNwSTNra1NP?=
 =?utf-8?B?US94R3JaWWZFVzd0VFZkOXNrdGQvSCtDYnVUckFFblVSQVVDb0hDNHprNERi?=
 =?utf-8?B?Z0dORHBjMmNzT1UwSS9lYW1xNThSQ3NVUVVWSktxOHhWZzVJMGxyMmlqeGl3?=
 =?utf-8?B?ZkRIT2FGYnlHYVVxYVlyT09HeDFLdTExbFI5aHFxckw5V1FmM25xT1JIb3JO?=
 =?utf-8?B?cTZ5Szh2K2tGY0s1TmVqR0xjU005eis1M21CMnpheTBwZ0tmYVdVMkVYZlBV?=
 =?utf-8?B?UXVLeVIxbHNFOGtSUThDSkdvNWFNUnovTlpmYUdvanNCTlRjb3h6cVgrU0hG?=
 =?utf-8?B?em9HYm9LYndnb1E2TkpnS3IxSTMrcXRhS3dqcnh3YnFNT1NLWmFqMGJ3V3BU?=
 =?utf-8?B?MjlreHVMTHJKekxiZG1OV3I4NUNxTjFuOE16RVoxc1Vab29HSTc4NGVURnhV?=
 =?utf-8?B?WC91ZFlLTHdNOEdpdUhEbTVXQnJFbW14T1B1Y3RBTWRLOFRXcG0vSU5TazBa?=
 =?utf-8?B?US96c083TmdmRUE5TTNsbCt5SnRsTGV6UkhUV21SSnVhRCs2d0k4enN5SCtI?=
 =?utf-8?B?UkdjSC9vSWQ2N0RDL0U0YlNsRzRvblg2WWxJTHo2UnhmeFNBY3hVVytIamF1?=
 =?utf-8?B?Q014SjM3L21BQkI1UkxkdEFJMkRoNjE2eXREU2tqQ3ZHbDV1VFBpc1BtV0F1?=
 =?utf-8?B?OEN6RUx2QUNONityaWVEc2xodkxNTWdxcGlaQytKRCtDOCtyMDJLejUzZENz?=
 =?utf-8?B?ZVhjT254Nm8zUjJpcWlERFhHMkNGSXFqME0zR09QZFQ2UGllTmJMVmM2aHZs?=
 =?utf-8?B?dllCS0lCYkloS1JRSzFubmlGTE9XdjBTWk5mNGN4eFlFKyt0QlFTcVBWTjFW?=
 =?utf-8?B?dTE5TlZTeFlscG5LZmlkNXdOUTRLeE9CME9rNEdZcDhOeHFmdWJSQ2JVTWFF?=
 =?utf-8?B?bC9YMkVmNEVMN1FDQ2N5ejlDS3BxdjArc210YVMyVEFYQVhuQlFrUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8a592a0-60db-4071-db5d-08df56e4f00a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:42:19.0362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VSXHQwvlMrwgYtJNjYTrYsHLhmOQikBmvv7+mTZt3MoRU6ji1YZ/iQLSOTBEftKS8Z6sPIc6DP7pP/kwk8jupw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB3803
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:42:32 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25346

Hi all,

as the holiday season will start soon, I would like to get do a feature
freeze soon now and a release ideally at the end of next week. There are
some patch series on the list, but I hope I caught them all, either by
merging or commenting. If you have something that was missed, please
point out.

If you have something smaller that should get in for 1.14, please submit
very soon now. The bigger things are more likely something for early
2027, specifically to avoid unneeded API changes or even breakages for
our downstream users.

Thanks,
Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center

