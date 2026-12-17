Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.55])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15007.1797487571705107084
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 22:06:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=osZZ+VM4;
 spf=pass (domain: siemens.com, ip: 52.101.72.55, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X3ys+YrY4y9gdn6Q8X2EkgjR1ATZd0i2KM1Y22O3LK8WLDvqlqBPALswj6Je6GljgNwtkQ0QIbcK/Aq7fikMJgnL2hu9YgLBF4+kOj857iVkhTuebR4Om94m2yCS6juUMNCd1o9XrgATLrSnNKJDuLeLTg0vKDtMom0ZKRg+Jg3vZKcgQaE/t314X00E7HMLkjMb/1tLSz8JhWyQIWscyQaFOOI/nKbe+YIUfAGMbaAuhNPeXo4SlsXdPW1hkrX0jw2bsBMm8WYSgr7IidJQg1NmVHNBzZLkgSYqazKXlTSNyDiyhIJmVdwBSNsVuia46fhcgDQkg1Hjn5cCWKhESg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bsjcl8fo4rPy5erPRwESw6KyIRUFppu5GkoTBEiUui4=;
 b=WCcL5VTWH9SFoOzSzVTYgzJlni1U6patoAe3uJb5wXvyBZ9cnN85C7dGDnBgYhSE4sx9I60MbGCiJae9AjDmbGHE9icfUsmuKTzApWr4qKHTJDBCNC2Q/vFsI5Ol3HF03RpQC7EdG46SepCSqmgR5rXlIRvLVDrS5lzhxWn8iO7fq2UG4Tthxg7G5vmWKMB93nf7IRYRynN9o4f8NvvKz2+3z33S2jNrV28hHVOVOfcHNvDT7jMkLtgPU9VqNHLRnhpvQtL+czWKYi0yD5H/UdCQY8lHqpSobOvhmehA6rb4hn9E63pBA+wre6dhWJrrRi7NpLIhWW43lGGxseknwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bsjcl8fo4rPy5erPRwESw6KyIRUFppu5GkoTBEiUui4=;
 b=osZZ+VM4MhhirZSTJ3Lmp68pbp5ktV/C2/xybQTJfMt+WlSByYgw04HMV4x+dr1S57nAzwMSckXkHAypP35hIc2FIHvi5Ay+0hV7BxzvCLgM95+RuaERw8m9c9zH7amF2ax6sOo2XBE57ClxpZcIJNaKXBIJMFcD3zeE6N54OU9ZgOY2E7huM7F21k90gIXAzaCyN5Z7Ul8k4Ofi9ny1ReozgSZ/Q2qQY0Wm5OFiP0HhmovPf8yTIJ08luXrDL3AujlSq1IBl7ZqamvKcFcvW0a/fodq2DIQfnocIQhEox7CJ/ixnmlq8fpR7E/o2HNAyIhVpPb6CMErtEN/qliV7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA3PR10MB9229.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 06:06:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:06:07 +0000
Message-ID: <79641bb2-3b80-4ac3-b93f-d761bbfe121d@siemens.com>
Date: Thu, 17 Dec 2026 07:06:06 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: CIP IRC weekly meeting today on libera.chat
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0030.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA3PR10MB9229:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2aebd321-4476-49a2-a1b1-6a599030f6de
request-id: ce85e3d2-2ad3-4a63-e502-08df5c03d732
X-MS-Office365-Filtering-Correlation-Id: ce85e3d2-2ad3-4a63-e502-08df5c03d732
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|55112099003|18002099003|261022075727099003|56012099006|261028144727099003|261021135927099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: VPTs33s8el3GLnCJPLHYv+ZRXaLI9AldJLaPC1OHhuM/aHRUcAur2/C5TQsVCljzBSOKvIEYBLZco9UehsVaJPYh1ijtwg1V50eo2xP0z8HbDNAoLdf9gt7k7XZEh3SGaLbkJnPIwMyeWP1zN8troAzJDq3+no6HsGf1/LFG+G/TCrpkqZz9g4ph/V00c39mUcLe9ISvF6LwlwcY9k3VtX83NPWm/yWixXO2vtyFRk/afL01GBU1lsMmkDCLrh6eZj6Ffy3VqmMADB585DYCghQM84oZqKIHTyey29Vf+80mdpQIqN10LlVnvStn3Gk/T54aDumTbH8FVFXjMJU9GBCVmIM6z9eEgDiitOYYj1TJp4BddzwtCxt1/XV7RBH9GVu8rlgS+WScI3xAs4udtgVUbXAsYdyEaG3gO8x+//39aqx80KDfQTCGHibjG37ixfhgAC0K3RJgUBdhAsB/MiSbTll1fRzlmc6tFv704o7Jq1i2XD/RQUlveGR0Q8lVMaPB6TZgQJOzVcxcxSWRjOCYeRlI8Nsys3UhiQqCbOjUTsIxqp4Qol3Y4DNQY3QHuuIjRZ7q9ePXkLxSCbn4gRU3A/i34R+Z1XWfP0EK9110vIczZxHNpAvIIU7uOT8H
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(55112099003)(18002099003)(261022075727099003)(56012099006)(261028144727099003)(261021135927099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGxwdDF2U2hzZTNHbE1rRFd5WnVQZFlqdjlNeUc5NHJnZUYrK25tS1BwUDlj?=
 =?utf-8?B?YXB4V3dhalJBTDN3M0RBUXVFbVdCZW83QXQ5dTJ5WllCZENtc3JqM3BXV0Vt?=
 =?utf-8?B?YmV5Z0NHc1JCNGZvaHg4bmVMQTRSR25NbDFuUFN0eG1kVEJiNGdyeEgwMzZr?=
 =?utf-8?B?bjY1S3hEeTcwcDRaTERjTmdxak4xQ090VGRFY0dYa2VNc0JkazVsRnRsQ3gz?=
 =?utf-8?B?b0hVdFZPSDlaRWxiUTBvMHl2VWtJL2k0a09GazJ5MFU1ZWpKZldEcDRlQXM4?=
 =?utf-8?B?Y0hnRTVzTThVZU4rVlVzblJTd29lL2E1dS94anloSFpzSzVpcFgxZFQzSDcv?=
 =?utf-8?B?ZGt0dzk0M2RPTXJscG9WS0NMbldZb3M0TEdPSllMWjk3eFZFV1NrQW1uUHk3?=
 =?utf-8?B?YlltUkhORWdQbVNRVVdvNENNT1B3b2owcWl3cEdZSjNpMTdWV2hWV2REQ1FE?=
 =?utf-8?B?dU5nZDBqczVrTzZ1aEs2MDloaEJoUDRlWUh3bGppYVpUR05mUU1JZ003WEEz?=
 =?utf-8?B?TWRWU0lwMnJCQlJpc2ZsSHl1Y2M4cXFxelBkR1h5WmlQVTArMkF3aHZ5VmJZ?=
 =?utf-8?B?VWNBN05oU3pSLzFjM2wyMlBqbTBhdUlIUHROWnFiZzhCeTNMVjgyM3VDQ2lK?=
 =?utf-8?B?SkpVSW1ZQ1JIWHpERnFYZVN4MEoraHFMbWtTN3RiOXBPaG5jS3hSWk0xNlhV?=
 =?utf-8?B?c2o4azhNWjUvMVBiQmREUVdiQVhjQW1nYmRnbm5tZ1F5MFV1aUF0QWl5YjNO?=
 =?utf-8?B?bTlZcFduNy9Wbit1RDlnY0NET214dWxGMnp5UzN2bzh6OUpaMFVZdThsdjln?=
 =?utf-8?B?aVpMRnRGK3NlT2FwcGFPR3VyaHByZHBwTU53YUNTbWxCa3JvWFo3NGVlbkNS?=
 =?utf-8?B?bC9EOThYL2hWbWFXZUpMN1VzaE9nYnlzVFM1d0VUWXJ1TjByWGwwbytOUVph?=
 =?utf-8?B?aUZEQzVCY21Hc3RsK0M0QkN0NTh6aUROcUw5UFBvZU5rYkFpRWhNdnFuYkgw?=
 =?utf-8?B?RjlHYm9ySlF3UlpwazVUNFFLQVZvTUN3KzNCelNpWHF2RGF3Qnp6YVVxU2NK?=
 =?utf-8?B?SEV4WUVCbWRaSUpFSk5UZTdBaEZXVnVYc2svblBNcU85ZVJpWmxMUityRFFa?=
 =?utf-8?B?ZHAyM2tVYlZqN3cyemJpVTViTzBGUE8wbFMrRzZ5OGdtdzBTbU5HZTg4emMv?=
 =?utf-8?B?STd0cWRzbWE3aUh3REhmR2VrQnRHTlpsMTdOUU4za1BpNDNmMzhoYkwyUjdF?=
 =?utf-8?B?a0tubnZyVW52U1JDdVZraEFDejBESDNhNFhtVWZLWGVvTEkzZWZtNFhmSDdF?=
 =?utf-8?B?K1VHU1l3UUJYMXVFVGd5Y1A3WFB0aTFseGVPbHY2VjRDRytwa3VTMVdHMjRY?=
 =?utf-8?B?R2lWNTN1OFJXSUJ0RnpJZTArOFpMNXpLSXdFK21rNUM3Q2lyckRKY3N1WkRm?=
 =?utf-8?B?RVBnSDMrYmt4blhvMC90R3Q0MDc1UXlSSkIvYUN4TUVlS1gzV3ZmM3pyR3l1?=
 =?utf-8?B?Ukpub212REw5YXlkcERURkwxU25WdW0yazUxU1NmR0FzVjRUQXhqOVJIOXd4?=
 =?utf-8?B?YmpLTUJnOGtGZHIzYXFPQUtsaWJJc3REV3VoR2g1OWdmbFB2dEkzcUwvbDZj?=
 =?utf-8?B?Tm9wSVp0Umc3Y3hCcW8weFN6d2IxVm9NZkYxVUZub0hPUVdDM1RPdVVWQ25I?=
 =?utf-8?B?Mm5UdGlOTndTV05nY1JHd083ODBOcHhpZFpRdE5uOG8wUXZ3enFIUlhocWts?=
 =?utf-8?B?dXJhbkovSmhqS1JjWjdFNkZTcGQvZElaNmVXYmxLZWRJTXNzbWhGOEVabDRn?=
 =?utf-8?B?dCtyQUZVVEdGaVZOaHN4QnIwSi9KTWd0QXVHUE02aXhSTEc4RnFTL3JkMWFP?=
 =?utf-8?B?SE1KUTVYTjhGdVduMUdlczI5QlF2NUJlVnRRbjhBOXBKZ1NsTXFXWmI0Qmtq?=
 =?utf-8?B?NDVVSUw3bjRON0MxUWhQVEhlVXRBVzlESlU5SVRhcFVZNFNtV2puSEVLSWc0?=
 =?utf-8?B?SVNDTzBJcG5oeXhMbnBQNHhKN0Z1alJBdUlaUE51d1orVjVMMUZ5bHZaeEtY?=
 =?utf-8?B?ZWt1M0hGUm9DbDh5L2h3U2hZZzNmRW1ueG5hczYzaFNud3NraXBRWUdJWUxh?=
 =?utf-8?B?V1FBVkZLQStTZmhNMU1ubWNzcHI5SHlNOXFsVEd2ZUZUNGFBcVhXSVdDS1RW?=
 =?utf-8?B?WWVDQW01WEduRUxlbFhFTU5aQ0E3RlI2T0NEMjZLRDRacWp5VS9xc05OUG5I?=
 =?utf-8?B?azZSZFBkbVdxWkk2ZHZQQzBETVoySXlEZXZyaXVlUzdzMnJBazB0V1V2NGJk?=
 =?utf-8?B?NGlaQ0ZlazFoanFIWGJoL3N3cnkzUVkyV25JRFRjZGFZdU8wZlU1UT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce85e3d2-2ad3-4a63-e502-08df5c03d732
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:06:07.5977
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +OEMT3cyG1BEb8oMh9gcSwsqv5fihuJh/FsUk7VJMPR1yaFLDWx+Q/BN19LcaOS6rn0+u8P430zYTHBF6uQMSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR10MB9229
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 17 Dec 2026 06:06:17 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25434

Hi all,

Kindly be reminded to attend the weekly meeting through IRC to discuss
technical topics with CIP kernel today. Our channel is the following:

    irc:irc.libera.chat:6697/cip

The IRC meeting is scheduled to UTC (GMT) 12:00:

https://www.timeanddate.com/worldclock/meetingdetails.html?year=2026&month=12&day=17&hour=12&min=0&sec=0&p1=224&p2=179&p3=136&p4=37&p5=241&p6=248

USWest    USEast    UK        DE        TW        JP
04:00     07:00     12:00     13:00     20:00     21:00

Last meeting minutes:
https://ircbot.wl.linuxfoundation.org/meetings/cip/2026/12/cip.2026-12-10-12.02.log.html

* Action items
   - feedback on / additions to https://lore.kernel.org/cip-dev/av7hL4LCGQKBZa52@duo.ucw.cz [all]
* Kernel maintenance updates
* Kernel release status [*]
* Kernel testing
* AOB

Jan

PS: I'm in a full-day workshop today and might be late. Start without me 
in that case, please.

[*]
Date the data is created: Thu Dec 17 05:47:08 AM UTC 2026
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
  Status: *Late*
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
