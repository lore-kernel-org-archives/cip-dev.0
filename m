Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15457.1796885568138014951
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 22:52:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=gct+GtJs;
 spf=pass (domain: siemens.com, ip: 52.101.69.50, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+meNb2rGhY2LNNVGQz+WvSE4FGW7HyZlOYYmtIEWCpWN5Evbn/tFcOY9Y2ZIOfklEofFcCi9k618YTmspUzGNUuXZvgK00A5wSvjLEy3Wo/nN1EOvkPtMDU5+1hgKgwZh/RgEebdhtP4lFUOSCI5PwOM44vPwQ4d+HpVHc6dH8J6XFDr84oBQO0m2vXLdvkAhH/pH7S6JZP7rtku75XhHxLiM/oeSXachTt7wMXwYY8l6EmD0CghmnOhKOlQiJIC54MwLRazsX1uAhraxO9rHYZcBAg7+UGMW35mmy3J+Kwm0GBlfMXGWOrUbhfcq7iyfV27eb15mqIJ+M7olC0oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aLH0Sf3x/25jaoBjEwmH19fYTYvWCVmHHmSQuV1OsXE=;
 b=y0uMm4iu+keYjcnPDRXEyW0/s4G3cdHMEuODbsmUqW2vK0jPa9tZm+CHfQiiOYuOMKNHnfOca5td5WfUf5FbOYXaubwWQ3i4fFVCRtaMNFyIsv6kHN6WtB+5AyfV7ONIx9Rl4BNKPLLqEQyqrZh8WtXAXkAt4nXswy3HjlVUdUyhpKR5WI8MuAdGPd08wjb9WEDi2qg3aWT2Vsb4HchZYYztyQZLfc6/9RsdTQdWuCKsFIBHCy94ZRm5puhrKuyTQLv0UgLT78fX+Yf3CacOUv4cJ3z6TIOcSi8ce9ysnxZjpriD0QGsda43Dp4AhoPYT06l3LswieD0NmtExEVygA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aLH0Sf3x/25jaoBjEwmH19fYTYvWCVmHHmSQuV1OsXE=;
 b=gct+GtJsvSOydroINxQpGc4js++eZALvYY1m6Q4SVm1Up2pSqtsgF4AcH01UmxzTmb7N6/gWpCNH39+grEr5dI+XgaBrkgL7vrpcSDohqEt15kvAEiHQ9FiP3x69f9j4if0zmg9JM1Tg2BCipYewCNg9mQbJVUXxDY+t17ciCmsJMFAb7LLpHqGbIIapaNgMcfhOqXQwYyIg1J2eF4E73Xj+Omw0Zfi25vzSIwmb3c4L9GEEJkwcmmQx6cBRsrOxg0Oy+i8SDl/WW2UCJ6giUfLXOKnezvsM9JQSxjGrE21jFBtNFpuR/TceLfs/999GccjJtAmLI0G28F4VmG3TTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI1PR10MB831318.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Thu, 10 Dec 2026 06:52:42 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 06:52:42 +0000
Message-ID: <adb8b9ee-a2c3-4735-b87e-9a3eeb359a83@siemens.com>
Date: Thu, 10 Dec 2026 07:52:41 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: CIP IRC weekly meeting today on libera.chat
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0346.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI1PR10MB831318:EE_
X-MS-PublicTrafficType: Email
client-request-id: 812b8c1d-eb33-4f13-b1ab-33f61b607230
request-id: f7cbef36-94ba-4e77-776a-08df568a2ff7
X-MS-Office365-Filtering-Correlation-Id: f7cbef36-94ba-4e77-776a-08df568a2ff7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|55112099003|18002099003|10067099003|261022075727099003|261026140227099003|261022105027099003|261021135927099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 9CqErPqJco9GA03rWpOIe7LPUufEK8Zg12lf03gD/SWT/xvMeUQE8tZWjun/Lwe7KHfnX6Tw99DhHEMehNnXrXj/au9KGa/qssLJDNsS/YZq6/XG7RelwEClFwfLEV2YWmo4+kveCI+rpABlTg6HysyRYA/n3eCFhuVV9Ye74nywmF2NeawKWoTiEDvOTSkH/Fl1sRZzyHiM6oKZv8Nw9feJKfgAsfyl9htqr7zdG0/JH4DSGOlJ6ARHJ17WbGCim+eSet06zjDtRif4umRS8UONnrvGA0sigymuOhER2E8FulFBx85Spf48L9n2Z6Pbkq8ctfmlLTvRPLebHsf3hTnYCamnr9d7a1fnECZLLKCZ+3B0xGwhr1a89+Cla6Y1QTk+nqLw2uy8unHva08pgEWfvg/LzSxMogGY+D9QW+YQS6QnUN5MOioVz7mwQxeHHjU9DGJV42CTpcXCxIsdef+laUtCJHQfmxRAhCQuhTsx1SOa1PjZAndyqJnQ6rtr4ZVjO9n5TVPlTpFAFNwAYOOnhFJKygc3armtA09BpDojsJUn/QBh+0IWWtijabB/ity9JAPedbacsoMPXmk88s4sV7S1YQf7lQQX0PU/aMniTS1REBaFdFr4IUg84psI
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(55112099003)(18002099003)(10067099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021135927099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjRxdXZ3MkREeUpkQzFxdHVRU2VCZnRvTzE1enlhaWpiSmF0TTN1OFV4dlJy?=
 =?utf-8?B?bEhxVng5UnQzakkrQnJ2TG5UaTV4OHRSMDlPc0JKQS9VVVFQUkhJdHFSdDZv?=
 =?utf-8?B?Nk02ZE1zN0thMmI3QmhERTRGaHdUeU1HR0doQXRtVUhxbXVSdFdjd0V3czlG?=
 =?utf-8?B?WTl2YWZOTnVFUXB2djVBNTNHUFV2bUdYc3o2T1JERnBwZndvNUJtVm5TSm1h?=
 =?utf-8?B?eHV6K25lUUsrajdyQ1p1TUdHWXNIa3VkeURaMUdNeWNrb1lKTitOVmUrbU5v?=
 =?utf-8?B?Y3M0Zk5uY2NaUDdDZ0MvNUt4eG1xbXFPV2lISEEwMVEzS2RDTUQvTGZuampw?=
 =?utf-8?B?ZTZDQmNnLzIyb0c2NTI3RXBjUTRBUWdzSmtvTUFtY2Z6a0l6RUFLaURmQkNW?=
 =?utf-8?B?YW9uVmZGLzZWSjYxSzlWdnNGY0QwTlhIc3lRZzd0bUtRWlBuRzVSYVREMEtz?=
 =?utf-8?B?eG81cnBtQnlBaHBwOTlqeVhnY3FBZ3NxaSszaVlqNGdXZnRKclRvVWI4NXlk?=
 =?utf-8?B?ekxVYWQzaHNTM3ZwNWc2NlM3UXBhT29jcm9HaC8wNkExbU80aDIyK1A2NjVV?=
 =?utf-8?B?QjVTVXV6TGVuZ0RhdGU3Sk1TeGM3WEk3eWFQSTFMTEdQTCtWVTVYUm1TMVgw?=
 =?utf-8?B?bzRRWUx1UFhBVVA1Nnc2QThLNlRKMEpqMm1zdVFpUjFTamJiVGZzdkl5U09Z?=
 =?utf-8?B?ZmsyeS9OVllSZU9PM1E0UHF0alZOY09WajdFM0VCb1EwbWIwTGRta0lSKzg4?=
 =?utf-8?B?b0lXT05LQSszUGIwbm82bCtaam5LNTI4OWZneXVWakFDdnpEeTVUMzlYZk1w?=
 =?utf-8?B?L0E0SmFjZ1NuU0NZdldMTm1mUWMxT0FhRDJ3UjlnWkxtdnBCMndHRzhzdnNE?=
 =?utf-8?B?dWViMVl3OS84Y1J1aGowRG5FLzhobTRVaGsyVno0N2I3bmJXc0xXeTBCOE94?=
 =?utf-8?B?ZCtBVEFHZW14WnBLdUs3TGJNci9nb3VGWGJwN3BHUjBDUlBWcFViN3dKN3lH?=
 =?utf-8?B?dVpra3lVcThaOVBVYTBnWDdjbmdLeHEzbXJ6aVJkWkpaTk5HSHRvdU42L1lp?=
 =?utf-8?B?eHNxT1VpbWJSbitVWFI1TGpBaDdRNmxHdXpKalc5Tk5JM2FNYmpmcWU2YjRQ?=
 =?utf-8?B?T2R5L05IU2hqeURYR0JEa0ZJem9LU0lUUVk0Umx4ZEZ0elZ5SmxtTkZIbksz?=
 =?utf-8?B?ZFRmNGNvL1lXVVFwU3YxSXEvSFE2L3JjRFEzd2VsdGl1cldNUEdQUW0ybUQ5?=
 =?utf-8?B?MVRHajdIazJMUmUxUnFncFFJcE9CdXpkcW1QemtrVEFyZHVxeEhjT2VtTGxF?=
 =?utf-8?B?UEdraHp3SXpQNlIzeDVVbCs2RHg3L3dWVm84T3ZsK0xrcEdhL0phMGpWQTEr?=
 =?utf-8?B?NVNIR2xRWEFWdzdXSVE2cXJ0L01WbmJkcXZtaEVEcldPVEdlSWNFRTh6Q3RE?=
 =?utf-8?B?bUpYTzFnZGVqVmU2N0tXTzJPdXJVY1c3enFnNlV6YVdyQlk2cDlsTnNybkE3?=
 =?utf-8?B?V1V3SllxeWtBT0huMFlsSmtPenpLWE9JMUE5Tml5L1MyMEVvMVo5cnBLQ2hR?=
 =?utf-8?B?V1lpQ1ZFbitlQnFrcm9ZUzlTTUN1UmM5eVVoK0dmZnFXS1Q5dVBLNUNLOTFC?=
 =?utf-8?B?TzhhR1NubU80TkdVMTRhTy9JQlVnb2MyeDc1Mmt4NFlQNGk2aWZ4ZEk4blVa?=
 =?utf-8?B?R3FzbGNoY3hHZzRDZE1vUzRndDZKQ2tRc0k2R084RHZNbG5DWkkvRVhOK25W?=
 =?utf-8?B?Sk9zWHlDTjkvMVcwRTQwM0s5eXB6Y2JsQ3lFZDVXelVlT1lzWGg5N29VM21W?=
 =?utf-8?B?SFZ3b3VOVTNQWEhJUGFSa2NVTzljWHl2aXI4UEhGNXFibERXYzh0TytxOWNZ?=
 =?utf-8?B?ZTByQmFsNVViZVBhd2xjZHphSWRYOFUwL1dRNzViamVWZXNNYU12VlFaOHhi?=
 =?utf-8?B?ejVFZHhRZmp2anU2Qzh3YXFueWMzeWJNWFBvRlVVS1dNUHVvcXNTNHBhbTRm?=
 =?utf-8?B?bFd2RTkxOWhHdnBTQnZqNXdWVWI3SXh4MmcwZGhnRTl3eitsK2p5c3JZMWsw?=
 =?utf-8?B?MWtmTXFJOExEYXIyOEQwc3RxRWpsTTErWTNKOWY3bDBSRXJGOHBvLzZQNEt3?=
 =?utf-8?B?Rms3Y2IyTTlLOGd2K2wvSVNnRlRNd1RXVUZYbnIxakFld3EwcmRYVUVWdndj?=
 =?utf-8?B?RFhzamF5Z1Zpbmc1TGpmc1dZdXI5aGJ4WGF6TWJVZ2RUZlo1MDkwT3JDaER0?=
 =?utf-8?B?R2hBSll4WW9kZ0pBM3pYNjJDejBrUG1aaVdVdWFTYnUwODNQcXMyNSs2bFJD?=
 =?utf-8?B?aGZpUTcxYUYxVTJid0NkWW1QZmFNdHBmdHFGbkQrUWtHUEgydEdXdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7cbef36-94ba-4e77-776a-08df568a2ff7
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:52:42.0711
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8eM/6MPjq36uTLqyjpMeRFzAxYXRkhkL5wAqFAXGpdTpsszlrB83PgcYKBbdm7+O9j1iY+qu+QQIlwXf/utY7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB831318
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 06:52:57 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25319

Hi all,

Kindly be reminded to attend the weekly meeting through IRC to discuss
technical topics with CIP kernel today. Our channel is the following:

    irc:irc.libera.chat:6697/cip

The IRC meeting is scheduled to UTC (GMT) 12:00:

https://www.timeanddate.com/worldclock/meetingdetails.html?year=2026&month=12&day=10&hour=12&min=0&sec=0&p1=224&p2=179&p3=136&p4=37&p5=241&p6=248

USWest    USEast    UK        DE        TW        JP
04:00     07:00     12:00     13:00     20:00     21:00

Last meeting minutes:
https://ircbot.wl.linuxfoundation.org/meetings/cip/2026/12/cip.2026-12-03-12.01.log.html

* Action items
   - feedback on / additions to https://lore.kernel.org/cip-dev/av7hL4LCGQKBZa52@duo.ucw.cz [all]
* Kernel maintenance updates
* Kernel release status [*]
* Kernel testing
* AOB
   - holiday schedules

Jan

[*]
Date the data is created: Thu Dec 10 06:51:32 AM UTC 2026
linux-4.4.y-cip: interval 30 day
  latest version: v4.4.302-cip116
  latest version release date: Tue Nov 17 02:52:16 PM UTC 2026
  limit date: Thu Dec 17 02:52:16 PM UTC 2026
  Status: On track
linux-4.4.y-cip-rt: interval 60 day
  latest version: v4.4.302-cip115-rt63
  latest version release date: Mon Oct  5 07:16:38 PM UTC 2026
  limit date: Fri Dec  4 07:16:38 PM UTC 2026
  Status: *Late*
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
  latest version: v5.10.276-cip81
  latest version release date: Tue Dec  8 10:25:51 PM UTC 2026
  limit date: Thu Jan  7 10:25:51 PM UTC 2027
  Status: On track
linux-5.10.y-cip-rt: interval 60 day
  latest version: v5.10.272-cip79-rt35
  latest version release date: Wed Nov  4 02:13:46 PM UTC 2026
  limit date: Sun Jan  3 02:13:46 PM UTC 2027
  Status: On track
linux-6.1.y-cip: interval 30 day
  latest version: v6.1.193-cip63
  latest version release date: Thu Dec  3 07:10:43 AM UTC 2026
  limit date: Sat Jan  2 07:10:43 AM UTC 2027
  Status: On track
linux-6.1.y-cip-rt: interval 60 day
  latest version: v6.1.193-cip63-rt33
  latest version release date: Thu Dec  3 06:33:52 PM UTC 2026
  limit date: Mon Feb  1 06:33:52 PM UTC 2027
  Status: On track
linux-6.12.y-cip: interval 15 day
  latest version: v6.12.120-cip37
  latest version release date: Thu Dec  3 11:32:16 AM UTC 2026
  limit date: Fri Dec 18 11:32:16 AM UTC 2026
  Status: On track
