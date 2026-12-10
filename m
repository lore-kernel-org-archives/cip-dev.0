Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.58])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24343.1796918928735882132
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:08:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ItFOsae7;
 spf=pass (domain: siemens.com, ip: 40.107.162.58, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Og+1rdVqbALL0xyxLIZ28YeLx0LoxLqBlXlgXHFVh9kA0HwRF/2v+DGc7OfFddT/Wlg/MsumNMAMOzgejac6nkN28kHqOABxdwNZwHAKSuowvox//zZnVXQi6R00YZlK9rBxNu2Eu1x79CXHm+kGNC+DGSuqtJRZO3K9g42n/kn3OGrfPKaQ8Oa61rZU8Z627e3xhrROMB/O93Q/2tmt1y4FKcI4Ul/44jG6eMjNEop2WRIGneQlIziaOsldM89j43RErTH1FRWFqi0OmCXMV0IubcEGVEGhhTdpFfXsdGUSE+mUdzaaKDmfYULBx9SCxytcJcsw4GB1EnOZFF1xbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J89HOvfY5sfzh24QFIWzhBktxn7zqw7///4ZrfLMZbQ=;
 b=Zq/EofeJPGw3T74vFUuuEFYLZ7eVjezziCko3QMXgt8AbmG8rX2W7tEDIa3tzyPnVMc6dgQlprzSgA8QDpetc9qK0QHcYI1Cn/Q8dSn0nBqcCNIav6mGUARqp8HXUBg39HlCpPlgJ2bveZF01bHokOEl1Nl5YddGKMU8r05NTu6wJ1B3wJNNPGZ0KG9ls/K2MzNvfaFbl545G1HjSQQDYROel8rDZ82KxbDU7Rx7rkYeABSIhEaBQa+Hk4LWmJ05KVzP+Q0XBemZePZtBHfpWdeEmGgf/QNYf7/ot8TkXjGiNNnY9jABwHI6+4DAMf1wgm38Wcn18Tsr/eA2rirZ3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J89HOvfY5sfzh24QFIWzhBktxn7zqw7///4ZrfLMZbQ=;
 b=ItFOsae7UzafnJGAII2HGZdcCsfuiAE4/WkmCP1z2y9ObosjEZw72R+0YX/6OmNNr0wW0/YjPxigH93tSMz+5QACmEMQRA/6DKCYbbcqkgE0TTinM0TIJZubtGH0iai3yXM4uweLefCkWIIdQngztn48FRpSlySjSK5qiu+84oa4B0Clx0Dmi+noriOhM+57HZYAj46jqAKW84z+05J2EcnlJuK7laA4cqQgEYPhNOtEhyiD2j8jXqCLQnCuKNpy1ZTme48M90MBn401pOCMwo1HhSnh6WSzUSoMXy4SWvHmDJnDA0XxlYZ3UUchIiH4U8Q3kjvJEL06CnFMHRvtCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by AS8PR10MB6650.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:08:41 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:08:40 +0000
Message-ID: <403692dc-6896-4b8a-82b6-187b9f4bdc49@siemens.com>
Date: Thu, 10 Dec 2026 17:08:32 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 05/10]
 scripts/Dockerfile.lavacli: add Jinja2 and YAML, pin to trixie
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-6-quirin.gylstorff@siemens.com>
 <27abcfe6-c535-40fa-9816-9cc11c48aad3@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <27abcfe6-c535-40fa-9816-9cc11c48aad3@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0401.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::7) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|AS8PR10MB6650:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2ff0b14-d856-4a9d-b3ca-a617ca3529b1
request-id: 23b6a888-1f83-44a0-5a86-08df56d7db59
X-MS-Office365-Filtering-Correlation-Id: 23b6a888-1f83-44a0-5a86-08df56d7db59
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|55112099003|22082099003|18002099003|10067099003|261102123227099003|261021133027099003|261022115727099003|261026121527099003|261022075727099003|261026140227099003|261026130827099003|261022105027099003|261021130227099003|261028144727099003|261026135527099003|261021135927099003|261021121427099003|261022113327099003|261021123027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: aE1d/OQWapR6Zz4CAJK40xa2lC44m2ReoOlYdz0oK+xuHcL1wNDXxqSiGBOf7zt2XeY5VcvWVve/OrVfdRwynZF2n6fKjv7zLxRMeYoay3yknLEtyO51ZxxQTd5p6okKNGlEnGU2rhIfyKwg6RSKyTyz8J+VM0vpp6K0db6XF6+Zfutps9Crts59rbsj2BNVSK1tKdJ4TbikFes0I9pzZebJY0DYxMoxwI5nKpV+gpL4dfkcNp2djeDW/vlmtmeMUQFFJ4D6SYTTIL34uw3ZEv2A/l8SigY9LMDrQoSRLTaKpja4T6GoiuuBKkovOho0wdHHOgTWSURfJj5xn6WKDDwozUNOMcrwJAy5mZLDH+rOdoXQW7qWj2ZBMknNWOJ3mTiBu3TEAg5rOqNFzvXt01WouCvaiGPrHySxUb8zeWTK77JtMN+hrQg690oT1Hpe8739XWR/6DRjF8B8LueWW4uwi6lb8ndva0eauYg/Ag9d3kZHlHqZynlHehR5HyevJucbWu9uBEmhmUE5RZcxgydKRth+cI+E+h8V0IAFbkXsb4GO9aUQRMihVGIKv4kXIVYbo2y1NRZT4ra7FltUnQ8RkNut3cv/9T+jZdiM9uCt2FQKLujPaCfZ6wI5NYFJP8Rq/MnwP+tH2pBgVjLy52CGEf4Dg/GzVezfefxhjFc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(55112099003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021133027099003)(261022115727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261026130827099003)(261022105027099003)(261021130227099003)(261028144727099003)(261026135527099003)(261021135927099003)(261021121427099003)(261022113327099003)(261021123027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bkZHRXNoUWt5U2Q4bE9XRGNUMHBSNDJqUjlYcEY5Z0w2U0dlc3gyODJYL2Nk?=
 =?utf-8?B?VXJERFRJbUJDa0F5UUhZTDdhMUwwTFMvamxvTUVQKzhTeWpHek91Z2pndFZF?=
 =?utf-8?B?UlVQcjRIb1ExQm5BcDN0Si8zV2RrVHBocmUzWmxoU0hSSGluMG5yQ2dDYlFN?=
 =?utf-8?B?c2Z1Tm5qQmJ4VVYxNHk4aGtROWRKOUFNZ0xtZGhYc0YzdnRlL3huL1VHemxY?=
 =?utf-8?B?c2ZsZ3hpaW5WdUUrQmNXUWx5MXpVaHVhNmxyNlBUWWFZc0JrOWJBZmh6cUQw?=
 =?utf-8?B?dVZ4OUQ4RGlPZFlpR0QvYWU0VWZxUGJIUlR0UWsrUHUwc3JKbXNmR3phMW9k?=
 =?utf-8?B?SlBmZ2xiV3NmOHdzcmNSREhIUjRhS0hUWC9qYzRHMU1HQ1N2a0RmMG5MVFN1?=
 =?utf-8?B?a3V2RENHcE5Rbnhldlk2N1VvbHdyV2NYSTNjR1dkRGdHSTk5aXNXVXo2ZzV0?=
 =?utf-8?B?eFB3MXpkK3I5R0FwejFTWG9aMGxwTXJCODZiUERkUmt1ZER4cFN5Y2g4bmcv?=
 =?utf-8?B?OGxPbG0xaDdVK05tdndwQXRleW1tU3djVldhOExvaWFDN0VwWlViTWtwWkpD?=
 =?utf-8?B?bWprb0JUQ25SYjJDU1UvZEVXdEpTUDhaSWRWTUd4SWFMZ0lPY1VyRlMzcDlR?=
 =?utf-8?B?TDV1aVNHNVZ5RXpnRHdwNjErNFRBUzBhUlhCNisrTGZLSlBNVEM1RnVrK213?=
 =?utf-8?B?RXZxNWxocFFYbDRSMGRxTjRjbGRyeFk0K2FTeEtBYTZyUUo4ZEoreFI4Sy9N?=
 =?utf-8?B?RTgzNDJKL2tMOE1vMmh0Q3JjSGxFb3BoUTR0cWxLUXlLVkFiVEFmVHVXU2cv?=
 =?utf-8?B?MWNoWTg1S28wRHlkKy9pcDBmaVFJcnBadDFKTXl5U3dqMDdJM0hxVTMrZjlZ?=
 =?utf-8?B?ZDRZUlRjUmtoZVZRVE93TmN1QXVHL0ZyUDZLVlhWQW1iRHNCSVhmZzU2ak45?=
 =?utf-8?B?UFRQYjBWUU11Z0dxbXc0WlpRdzRtei9GVk81NW5rNHFhODRKTkdRTnpsNWRK?=
 =?utf-8?B?SlRmR3J2bWt6czg3c3Y3K0tzcUg5QWdzVjVvYkJaaE1NWkRZUy9wSlp4blo1?=
 =?utf-8?B?RWpTQy9TOXdEVHAwZUYvUm9aWjNuNWY5MlVYdWQ4c2ZDWUZxRHM0dVFCQ002?=
 =?utf-8?B?ak9GNmtZamt3MWlPM3Q4N0NsNk9Za21LdDM4WnlOQVl0dnBVd3lDOHVyMytr?=
 =?utf-8?B?ZC95TFhxRWorMGg4dDh2M0lyajE5RzRWVnpRTFMxUmdOQmh0TjM2VGYvZGto?=
 =?utf-8?B?Nmp3RjhLYk56dUU5SG9CN2p6ZURBT0Y0cFpiVE95SjM3KzBUUEhlMmcxdVRR?=
 =?utf-8?B?QUtLVUg3YTBFbVFTSzVBN3Jza2dHOVBhOWp5UndtVjlqc2V4RmpnZjhpQVAv?=
 =?utf-8?B?V2ZLUUFEV0NuWndEenphOGhmRDlzWTRrdzBrTDd4bVRSUFB2U0VuSFVSQ1Vp?=
 =?utf-8?B?UU9zY1J1THY3Wk90cFBLSmVLRVM3TkhRNmZVaEZPUG90L2Nvd0IyUkNRK250?=
 =?utf-8?B?UFhpNUdCaDdCS1hEbWxMVTJkbUZYa2QrV25rYlkvWldmSzlFMnU5eGYxcUtX?=
 =?utf-8?B?YUJ0aW5EUG9uQ1JjQ0RuUy82eFVybC8zMHp4VWd6WmdITmsvMzRISE0rdlE2?=
 =?utf-8?B?ZW1MSGNZVWVPajFsam1GYmpud255Ly8vQmc5WWV1UHcvOE8xclZyRXNEMStX?=
 =?utf-8?B?YlFnOCt3bmpLUHVscW92TU82TTJMeCtRSkRtTGx5Q1djbXRjRWxRZUEvV04v?=
 =?utf-8?B?TmdlZUM1ZW4yeUI2YkkrdmRmNjdYc1cwazFyWGxvZkdjck92aXB6RmRkeEND?=
 =?utf-8?B?OHFXSFFlek4zTzBiMWxVS3ZyeWZJOE5CY2kxeGhLUEwzeHEzLy9MTm92bGxD?=
 =?utf-8?B?NmhDcHpQa1ZOcE5vb3ltVzgxbVpPbGpnUmxRaTQ5RDg3VElyYlp4dG9QOGxm?=
 =?utf-8?B?UjByZmVCQTdTZWFVS21PVVFLSU0vOFVTUUJFY2RoSVQxSzF2eU9CQmxkZVhP?=
 =?utf-8?B?S21YLzRLbzZuVXZwUFYybyt2VGNjU1doVExiY0JxUE9abkk4TG1LbTZwM00v?=
 =?utf-8?B?VlBSdXpsdVNoei9JUEtCU0h4c09KZm51MWYwRUtRUkdtVE40UkdOZ2RqQTho?=
 =?utf-8?B?UWJMTGltMUkzeFN2R0t1a25QUTNuZWJRMHE3RDdUcEFJVUJPWitzWDVMdldt?=
 =?utf-8?B?ZVdWanFhVUF2TXhBeHFPZTkycGczY0YwK0tMa2hqNmE5N1RMdkFHUGsrQzlB?=
 =?utf-8?B?MTlPQ3N5bis3WFFiNTgxQ1Ewdlg4Nm5aTkdocnp1OG5MK2pFSE5OOXhZcTlM?=
 =?utf-8?B?OGhHRGd1ek5uYWRCeFFYY24zN1dRQ29jRGxDMFYrSzJjSy9abU5YVVJ0NWJ3?=
 =?utf-8?Q?QSbdoAFWsUFay3sk=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23b6a888-1f83-44a0-5a86-08df56d7db59
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:08:40.8943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7gmDVmC7jAZwP3d9jJS0X2VkOGE3RNt4quIsG92XN4Z4sf2WhLlQ1lt5bxhHF1cgccAapUMJB6KyIrWfrFjwRfkR5UJSMlhIx8LFlXMaHSg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6650
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:08:52 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25330



On 12/10/26 4:32 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> The LAVA job generator added by the next commits needs python3-yaml and
>> python3-jinja2 in the lavacli image.
>>
>> Base the image on debian:trixie instead of the moving debian:stable, so
>> that it has the same Python modules as the CI job that runs the unit
>> tests of the generator.
> 
> Now, who will take care of moving this image to latest Debian in the
> future then? Can't we turn it around?

I think so we have no bpo requirement which would make it impossible

Quirin
> 
> Jan
> 
>>
>> Rebuild and push the image (see lavacli-container) before submit_lava.sh
>> uses the generator.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   scripts/Dockerfile.lavacli | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
>> index 763ed4dd..b1c89ca9 100644
>> --- a/scripts/Dockerfile.lavacli
>> +++ b/scripts/Dockerfile.lavacli
>> @@ -9,9 +9,9 @@
>>   # SPDX-License-Identifier: MIT
>>   #
>>   
>> -FROM debian:stable
>> +FROM debian:trixie
>>   
>>   ARG DEBIAN_FRONTEND=noninteractive
>>   
>>   RUN apt-get update && \
>> -    apt-get install -y --no-install-recommends gettext-base curl xmlstarlet lavacli
>> +    apt-get install -y --no-install-recommends gettext-base python3-yaml python3-jinja2 curl xmlstarlet lavacli
> 

