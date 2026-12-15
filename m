Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.100168.1797342612588136568
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 05:50:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=d2K6Os07;
 spf=pass (domain: siemens.com, ip: 52.101.72.42, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HmRe3NovjgA+tF71YgWFdK9nzD+lEFWoD0VHUknVtrXno6MfeccRvN+D8gb8lM2K2rCotlCaCL32nnoKHh7uGimUxIodMxcQbO/4vKvbLkk65EgQjyUhzzL5m+a4h18X+f6MbmCXf12eC/1r7mswDpkAUZ9bmJ3S6+eZW1ynOv3uFeUY5Ll1GLEgOXHmH9xQlsuK/aclqFJ8hm7qcXc4of3yufvoK5iGXkgOlf9qtQ0HY7BWI5CvIgkEdELFSQHiWZJmjlnsEOEzfjsJBcpoFUCOpOvQLhLfkdTZ//IBn9u8pKdXaGRQ/1ABUvzGLRChtQJqu4eyFGid3dwRSMqiwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DXTCIj+apiibIH85/5eoqECU83jfbc3OEee8RKWyjbU=;
 b=laQ6KgTLy/Ymtl/taXujzxsqxzw/a/K4rcLC+x+TMP/CtA+yW71JVbfU66CLiWBK+c9mTqv2RnDjvjn3GlVz/ULjlkoJbKWmZO4bZ5CnYcWtNSWcgq+wflYCmPP4qNzA2T/WgKwson+Y9l7BUNKHNX4wIPdcVbMOeuOzdG7sz5zCdXqKvRZTCj2QcH54+1AUBKmrdJ+oMFTnlSrohclEyRMQpfOzzG25TjG5GkUAzJZtqpPAWvJqNsMI6SP2hMpq7mgfo1PBVCoZ2IovsklzRAvBLQu7QndkvR2xggs/ytf5W3SqcJXr0IrXYmE6qsYoG11pc01AkMM5of7tFsSq1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DXTCIj+apiibIH85/5eoqECU83jfbc3OEee8RKWyjbU=;
 b=d2K6Os07El5Ys1d/k1QEQW6Q8YWtK4nyFihvsJ6AXbkWxfKBvXqFdto47D9EE9ZwcZZZvpTED429+iEWK693sI4cM6igarpKCuZDtt76IJk0mwDsgHCDVmGNi44iDWmPMohlCeoWyj04pFeP819nzJ1G3NjLu7kvrWfLtkZYiO45Y11IeoWZ3HGCY4fMDGHFt8uq2p7D7MVXbnh8fKlkSbIOlkk71Jtz3mls50mbU2QvEksajh6oTLe/LfYObLt+WJl1RClRhYTC7KRXQBkq09PGYexEYPyVDUKcyXrhr4mdVZdrUyCDmcyrKW0/PEuRNsokdaZbgvNNbv6DqPOZ9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAXPR10MB7928.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 13:50:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 13:50:07 +0000
Message-ID: <95b21354-93ee-4c8e-8825-3b5e9e95923a@siemens.com>
Date: Tue, 15 Dec 2026 14:50:06 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
To: cip-dev <cip-dev@lists.cip-project.org>
Subject: [isar-cip-core][RFC][PATCH] Kconfig: Exclude security image from
 buster and bullseye builds
Content-Language: en-US
Cc: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>,
 Dinesh Kumar <kumar.dinesh.h95@mail.toshiba>,
 Kazuhiro Hayashi <kazuhiro.hayashi.f74@mail.toshiba>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0384.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAXPR10MB7928:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2abf34c9-ab17-43c3-872c-3f2d57395252
request-id: c4fed0f3-6157-4cf3-7831-08df5ab2546c
X-MS-Office365-Filtering-Correlation-Id: c4fed0f3-6157-4cf3-7831-08df5ab2546c
X-LD-Processed: 38ae3bcd-9579-4fd4-adda-b42e1495d55a,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|55112099003|10067099003|261102123227099003|261022075727099003|261021121427099003|261021135927099003|261022115727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: dGqg4zvDMlOL8wRdG11Kdir0s4gbb/TFehiaN/hRqPb9QMgTLfg5/hOKwqilAsBbILkUCNca0u7E7FyUxVol+Qljc+NDFZwkGrikLzfErY1p8aPgtWEZMku8qQ7ofGC1WqcUJpOhmx2q0AcmA1/E/fp66SYVyTNBfLiUN+5DZPXsXL3dXyK+h3lmW1zt2MxzByhHBKcjBO/nncUC8b5zDpDcJG7cuRurDXHoQ4holVEk+fJX1lsOXnWp/+43k6j0lUmgDFDljmbwniw1eYD/hfheKEE3MwH078D0yfBz/Uyvzl43Ps+0W+rkv3IchcvsB4hitZANeVemRCqH0bgplcsMnAqF+Xr/MN6Kgh9mljd0UlDbjTbLle6AmbKaZLSHHe/bfw1WxqjmSmQRLy+uKt9JhdD5q+J06AnKc7X2zLPBHWEq8wMgOVirnlfYhTYK8T6oFEazhbElQ95L4HacPHSeDEhCzuXkr+M9Tx4KXOptTcZblf8anaFuJxpDm7z47zyrCLEq99kIZZK8gQhaaZVuRHGqtXp65IzOg8uPa0PZsh+RoXRxYz7PUTt4CiJh91+k8U6geZUBcWW7LhBtRMmkzx/TlYdXcFnfVF72yB8zZSluidOA/57h+du3eFCHPOjEZm34I3nL755rG6qDuhSd3ym7Zc+0Bmh3e4M72KE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(55112099003)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021135927099003)(261022115727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V3VSZitjNFNYcHRzSHBYNVhuSDRSQXQrV1lMUmdlQnVlTnZQK0tnVUlHem4v?=
 =?utf-8?B?MS9jRytwREkzZnVKc3ROa1RneC90dUMxNDhVVkEwdHhVbHVxSmlKeWc3QkRW?=
 =?utf-8?B?ZTZJL005RStONThLbithY2pXUDVvN3NlUVNxTXpyTnUxZmRxS1FucGM2Tlpt?=
 =?utf-8?B?dkp4Z245RjZIY1VHbmpFdm1RUHBlY2RvUVJSNmFwQS9CNjc3TjhKYnEvRVJP?=
 =?utf-8?B?Sk40dW12ZFBMNW1uNjBMVWlKY3hzaGZxMGF5dXF2OVVNVVhsMDUvK1NTL2xJ?=
 =?utf-8?B?UEp6WW9rUlFCSnNYdmJYWW5SMG45UkEwTFlFQWFFNktOUWpsSEJ2TDlHTzla?=
 =?utf-8?B?UFBKaEVvb2RRQkV5UUNicXZYRlh1U3lialNodG5tVkNlYmZSV2VON2N6eWF3?=
 =?utf-8?B?RWMvUmtkZGswRlVqOU9tWExjN0xTUFZBQWVBUXVvLzBIR093bTZMZFFpN3dv?=
 =?utf-8?B?MmpNNzdDMkNLNzBJMmlLY3MwbkxMNVp1bUtyQVFiaEdLUU5zV3FGblpWdjJ3?=
 =?utf-8?B?aThkeUhVYlFJQ1V1REhUZDYyUUdQR01qbHlLM3dUYnp0MWFaTktySW1Wamts?=
 =?utf-8?B?TFIzYytkTFJRWmcraXpyblhZQ0xrMFlXV3hVVFBLNm5CNlI1aWxHMHBQRXl6?=
 =?utf-8?B?L1F5MWNkM1Y4cHYrZmEvNnFNZUtOanRCZTFMZkpEb1k4bWRlLytQNnJDQkdn?=
 =?utf-8?B?VzAzYXRGRlh0V3h3Sm1SMmZsaHRQVVB0bnpSSHhua3E3azMzZ1AyRURBTjlE?=
 =?utf-8?B?VDNPbFVaMm1CVDFtaFdENHVFUTd2NjQzdjJrQmwzemtHaFNOb3hPOHRib3ZJ?=
 =?utf-8?B?RTVlaGJSMFBxYkRRU0x2dnEvN3ZzeVNFNUdrRG5UL3RmZHA0M1BmYVBpbHFN?=
 =?utf-8?B?ODdaTXRHUXVRUXVQdWQwZVUyNkRwdTF6ZEJQUHNWOXN2c0RjS3VMb0tGcnQx?=
 =?utf-8?B?UWV5anE0RXhLQmxwZHl1WmtzMGc0M29YdHJ2a3Q0NjRtNXQvNUx2cmlLUVI3?=
 =?utf-8?B?bmZKV25MckhYYzZ0a0JwcVVWWWJydzBaRnd2OHJKL1ZCSmlEOXJoK0VGYVRF?=
 =?utf-8?B?cGtGSm9rZENtUmZ2d0RzNWgvRk1KMHEvMEFweHcvMjBzMjVoNGpiTWZmVVFi?=
 =?utf-8?B?cVJXVEJnOU5aUHpvb3dJTmRwZzBVTk00NElBek9aeUZmelBDTGVSajZjVUFy?=
 =?utf-8?B?YnJVd3p1UEZYSEtNZmsvMk9NRTJhM25GZStsWmlJaEpnbXJKRTl5RlEzQWVz?=
 =?utf-8?B?TEdUTTV1QUF2M1ZGKzdVTWpIWGc1MTlQNUc3dE5SYUZwb2E4VkhxZUo3aFJX?=
 =?utf-8?B?RWVZci9lWUFGRWp3NCt2ckpNWFhTRzV4RExTRnd2dmx6V0YvR1dDRGhjcCtN?=
 =?utf-8?B?UzJjc2I1SHVkMXFiR3lXbkMweGI2bFZobmNnVGhod3VuL2NQbGlQWVZEYXZi?=
 =?utf-8?B?TlZPTGNDOXZEODlTU2ZyMnQxeWVPWDZaQWdJUFlmdEVrZk9BQ3ZFWjlaUTlu?=
 =?utf-8?B?YjhiK3d6YS92bDhEc2JtYlI5eW9uek5sdTJXZzhNSURhWjR0TVdyQ0NqbjZR?=
 =?utf-8?B?YkhFSXNCazRMTFVVbHJhUmZ5WDM5MlZPeDYwQUE0aHNzL1N2MmR0M0h4UElm?=
 =?utf-8?B?dGFiaWNDUkVqL0xONmRMZEx4WXhKZTk3YVA5cGdOZWl0cS9ieHZMMU1iSmg0?=
 =?utf-8?B?TGtsdEp0citOMml3K3dsZzBKYXRjV3F0dU9tMXJQdGUzRHJLTjdiaG40QWlN?=
 =?utf-8?B?Y1pnUk0rTUFpZ0xXTktzOFI4S0dMRHEzdGZLajVsUTJTaWE3Q2dOaGRkcVp2?=
 =?utf-8?B?d0lOdFp1SGF4ZCtwZVV4SFZZQW80QklsT21XWGU0dTM0M0FsQVFrVDJzNVRU?=
 =?utf-8?B?SHpEK2lIUVEyenlsaUE3L0g3dHFIK2s5ZHN2YUZ2ZU96TGdzQU1haGEzMTRr?=
 =?utf-8?B?VWVmallwQWR1WWlNMVI0VWlXaE9tV3ZDQUFnMEVEY0w1TDNib0NoY2FsT3lz?=
 =?utf-8?B?QXJNNEwyblZJejJqM3ZqaHhpRThLc0R6Y2lGSFJpSVNDbXFvQWh6bVNtbk1l?=
 =?utf-8?B?Z3lrdTFpTGFqR0hxdEtsaHJkK3NZdW9FRGhrcjFBaEVHQnh1enB4Q2xXVzhD?=
 =?utf-8?B?bGRJNjBpTWM4UXNnLzdrY3Zmd3hTVW01THR0YStGOVU4RDFzb2JtT3VCWTZO?=
 =?utf-8?B?Tk1pZW1kUDhja3RnMXJ2SWNsTFlFM1I2VlI4OFVPQnh6Yk50c0lQb25YMzBq?=
 =?utf-8?B?aDZmN1hCOGNQbTNZS1EwN084UXFoRmt5ZUhyUHUvTGp0MFJkQy9nc2IrRUtD?=
 =?utf-8?B?UGh3bTBjVmtnTHFESkgwQXYrYWFKUGIzamROd0tRK0RWbVlHT2tXdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4fed0f3-6157-4cf3-7831-08df5ab2546c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:50:07.7630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CWg6ysNqJ3SYgik/qv3S+M1aJ9ZLZD5wBPnriM9hwU2mQYqVUbOGBXe2GDL98K9kaAO9VYvFCHNXlQ2fL5VhHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB7928
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 13:50:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25408

From: Jan Kiszka <jan.kiszka@siemens.com>

There are upcoming patches that rely on features only present in
bookworm forward, plus we are not testing or even qualifying older
Debian versions with this configuration. Selecting secure boot or
disk encryption is not affected by this, just the security image
integration.

Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
---

This is just technical encoding of what we were discussing in the TSC 
call. Could be augmented by checks in the security-customization recipe, 
that's why it's also RFC.

 Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Kconfig b/Kconfig
index 163813b9..be7a783a 100644
--- a/Kconfig
+++ b/Kconfig
@@ -287,6 +287,7 @@ config IMAGE_SECURITY
 	select IMAGE_SECURE_BOOT
 	select IMAGE_DATA_ENCRYPTION
 	depends on HAS_SWUPDATE && HAS_SECURE_BOOT && HAS_DISK_ENCRYPTION
+	depends on !DEBIAN_BULLSEYE && !DEBIAN_BUSTER
 	help
 	  This enables security, encryption, secureboot and swupdate for IEC 62443-4-2.
 
-- 
2.47.3
