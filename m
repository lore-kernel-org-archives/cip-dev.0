Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.8])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11078.1797430072929717431
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 06:07:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=AaI7VlOL;
 spf=pass (domain: siemens.com, ip: 52.101.66.8, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gy7qO6o6DhBSdMqhAkqFgw0MiVhJ7g1fK1mAtROMWLHo/1VhZIeFfCnUQXpAc5liaLycNeETBXW5Igslnpwk6zP38nztMi4qIYnuTtsMsd8hJ/Hj+WGvcEySIA2Mc6XAJThpU9YAETOwoPkvwb169LrtSx7NxJmG6LuSn93SJaB+IvF7Pueao4vkmCkSmwLIsIGkK9xOV879WWdeWjb+cZwnnX3G/XtQEeg35PkfDAsigMvt40nYH+1+ZqEw3AV3zOG57P7LDSd+xTumxKfj3GOjV6XREu6JrEkSWX2ejPUwCYRdmMSBo+eJOWfeouFA4Jj8O/suf1e9rPh9hDvYBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e4kS+34uvndMky6jzi8sv5aH5tc/4EDkidCuzXspcCY=;
 b=r8aLpDU44MjZI/5aIm4gUdzcaA41EMYCgMbJrcWpPVDv2LXobLY0doz/PeI9EN9X/SFr7RkrhKbAuxTJz2g4L4yHBtbso0RJhUX2gB4TGqlbP0j0TFQva2iLnc5ohHEPC8rAdowynuVGZ/hLoR+uie2E4Jc6djfAS+W5+lERowtNeZz7yKeFqnstARBgBtCEDGZUHijbXJDkfcf47hb3TSJiNCEVIoJTeixcDCPIRVTN6rX/6K5k6wriAnFldvzTon1kNbwn2m2B2IGRo121yGwISmnn8NTiBp2rzJaz96ywe8EcZ+mkc+pEWEG0Y5TDIee+CJtik6jTMKroCLx5Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e4kS+34uvndMky6jzi8sv5aH5tc/4EDkidCuzXspcCY=;
 b=AaI7VlOLo0EI4v0PQA4OCg720Xrp+I2xrqpT2gloSFjlneuQWZJ9ZyV8LEDJgI6NzG8/qYKqs55Q9PquPbIot355PsBqlZUy73b7yLtTDJ+0L9nDYBQ0Xod1tVnNS2UvOGuB+AI8J2v2JYSNv4wO0vI5N43Yy3Qx93241LUdgLdQwAdgXSk5/PaYvUJPn0N62n1RnlS6tM00BW5jMd5F4XxtLcrhKjzVieRPEzCcM+Oq3qiCrvzQsXfepLwfSbCEAjCTHH0pFnwAWXA61F38bneNfnenvJk6tp3vWG0vHtqHKjLjBkOBcCsr5Ylx630WBM2FULFkYMGOM248HlEaAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB8PR10MB3910.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec
 2026 14:07:49 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:07:49 +0000
Message-ID: <9e47624c-ee25-481a-9ba9-48bf39c6aa2e@siemens.com>
Date: Wed, 16 Dec 2026 15:07:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 6/9] tests/templates: do not
 fail the test for an expected swupdate failure
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
 <20261214141246.1443907-7-quirin.gylstorff@siemens.com>
 <ddc2686c-63da-4847-8235-17beb18e991c@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <ddc2686c-63da-4847-8235-17beb18e991c@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0001.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::11) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB8PR10MB3910:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6008f93a-2aa2-4532-aeb5-5a5e6e9a8b25
request-id: 4c358b3a-7b02-437c-72ec-08df5b7df753
X-MS-Office365-Filtering-Correlation-Id: 4c358b3a-7b02-437c-72ec-08df5b7df753
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|18002099003|22082099003|55112099003|261026121527099003|10067099003|261026140227099003|261022113327099003|261021135927099003|261009223027099003|261102123227099003|261022105027099003|261021130227099003|261028144727099003|261021133027099003|261022115727099003|261021123027099003|261022075727099003|261021121427099003|261026135527099003|261026130827099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: q33V9Nz2J36b+k9h6AU4I871oaTe9FZkm7lT0xC9mpSs48FGzPJfzCNMIXe/0AE1tuqq0pD+Gjlh9q1P7l5GrWpl68wzTFymgCYQfwNpLpwQ+Wmw2RnxrRdiXAP8VQ2OuF+3WPa91n8s2+tRdUF3ZRUGDgfaxxcT6IzP+HITe/I6c61z5A70gc+e7Xwuw/sAesnS5YcLNmeBCpjbj9xuGwo4csC9qNy/8+jgPw8/GGD+/gdB5wS+s2NkyX8PEZWhWGiv0sCrjq/8M7ltYhgGCUKT5TILLaJMazYna2PpURrLWJoMgmqyDz9AHOynziBuODsFM5cTRpowPp7JDxW+9UWnEWGTDV97e4Ox+aelfbDmdwAhe2KXSus1Jf6VhUDg6/Y2dJWP9/aZaPcpdtZ0feNLmr9iTt79YEOyKuN7KzdN5Dw7aaGAT/XOU/MnVUA9HY1uYIROofscQaRDQklHa/qqiRSGqDcsffZWI88U9kYFKvLKqEpunzRLmIZ1APdanQdB4CesUDvAGUpCKssUnMpXIe3MfjEVaaIf5uMz+lU7b6QpfNTPIP/vbOI6E3xTrI2x3qR7+Kf4Mnzl4VeB6uy2vkBbqzpcNYUmmdH0Ctfw5ZDdM3sWCCJnR4c58LKVOK7YuwwxZGbk4afztirJ2F8zTeG5PdHqjpVWpOA5aH8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(55112099003)(261026121527099003)(10067099003)(261026140227099003)(261022113327099003)(261021135927099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021130227099003)(261028144727099003)(261021133027099003)(261022115727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026135527099003)(261026130827099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cjVQV29ZenYzSFhNb0RNWnVXVGJ2bTlZMmZUTnJkT1k1SUZPYk1LZkNxNEtE?=
 =?utf-8?B?Z2d3WnJOaWZJcXEvc1p6WTBvbGhxcjk5bDBRT3ZSUjR2dGVDbG5kakkxclpN?=
 =?utf-8?B?QVlhN2VPcnpCek1wRDJNWU5XQlQ3dUhhM1Jqc25XVW5QcTVHb1lOZ1lZQ1JT?=
 =?utf-8?B?RENMSGplaFFPSlNiTW53Nlp6OGU2NUJoQ21EUE1LMUM1ckE1UE5Zb29EUjZz?=
 =?utf-8?B?aDRhQ21VMDlCUVI4SjBFRTA5SkxINStEaXJBOFB3bzZ2aE9UeVZsSW9CU21T?=
 =?utf-8?B?VDJ5d2hzbEdMNXh3M3BIelAxcURGSUxIT1BZTnhybmVXdElva216Tm04Y1FO?=
 =?utf-8?B?Wm5aeG03dWxzUWxRRFFubWNFckw0WEE0SC9kbFVSMXEvOTZNNzd0UjJSdUVE?=
 =?utf-8?B?MkJGZU5rdGhYRmJOSDBlbG1iaE5OS1BIdGRoZ2U2NDZmaG5sSTJPdG1JZ1hT?=
 =?utf-8?B?WWNsSW5KNGp0Wk1iMmNJQzJoMi9mbUJPVDI0WGlGd2VIUmhWeHJLNnlQR2Ri?=
 =?utf-8?B?cU5PcWFXVFg5ZGhMaG1FRHdDM1lSRjhDUkZOZThUbk8rL3ZMOEdXczJiSytn?=
 =?utf-8?B?VkpPS2lVTnJkWEVNRUJBVmo5TTNnYnM1d2NHL01iRFFEUm9Ub2U5cGlFSEts?=
 =?utf-8?B?VndoNmVzZzVDUW10Z2xTenFWYVFJRkhQRHVteTNVRUdOVlBmUE9jNnhZcHhl?=
 =?utf-8?B?elhoZGFId2lYaDFoZklWM0wweDc4bEhmaktSb210bDFIWlFDcjM3bGhieWZM?=
 =?utf-8?B?dmJlNnRLVUVQaE5mQVpNcjR3MGNxNGI5VWRHeG85VWR4RHA1cm5NTi84SzBB?=
 =?utf-8?B?YXhyQi9hY04zTm00ak1WRmZqM0lNQjdwWit4bzN4TGI2QmFwQ2VNNCtlUXND?=
 =?utf-8?B?R2VWN201bVVscEl6MnFUKzFPMTBxZnRnT1hjMWMrRGh4NTNkYURmd2QwTWdi?=
 =?utf-8?B?OEs4SzNub2ZvZDJzODkwai84U1JJYU5HTXFHRG5UNTJNT3E5emE3QmZGKzRs?=
 =?utf-8?B?VnVHOEx3ekFuOG4wU2lWTnVSbzFuRkJBUy81RDFtamxxZ1U4eFU4ZVBDRkFy?=
 =?utf-8?B?VXc1MUVRMUU5R25nbjlrWTF0dGlDSS9DYXkrRjN1dW1aZGZVS0hDajQ3VEkx?=
 =?utf-8?B?QWVCMUc0OER4cTczZzBVRlFselhncmVtU2k5bWszY3BYellCRjhQdzZkWHhZ?=
 =?utf-8?B?Q2pGOWEvN01VV1U2cTJOQkllazdjTktMME9sUXVWejN5TzdMbEEwcHk5UUdX?=
 =?utf-8?B?SUl2N01qMmlZMzdYblRMZ3Fwd2l2YXM2VGdrQ2RqV1VOb2UzQUR1UkVqL1Zj?=
 =?utf-8?B?UldnWDRCOXRlV2p4ck1GTW5Nb21yTE80OThZRGFTa0pMVnFSK2ppamM3Q2tZ?=
 =?utf-8?B?ditRYkR4amhhTW93VTVWQUU2VE90bnUxaEZBaVg3RXVZSUJkaEhBb1NCNHdW?=
 =?utf-8?B?UHdqVlRMTlpFUXY0dWt0Y0pMRnJIQm14ekFWQmNZNkdRRW13YmRzQXZHODlM?=
 =?utf-8?B?KzUydFJtZU1ISXhJd3o3N1E4UWpYYlZ1ejJiUTNBUlVkUDIxMjJ0VEszY0pT?=
 =?utf-8?B?NGtpbVpSTk5GL1dvTWtVb3JkY2pZVnIzSzVlOW43R0tlMEJBYnZvcXUxYzlw?=
 =?utf-8?B?ZzRCQmQ2TVBDOStMVGRER2R4ZUw1UHRremV4STJ1SGVDeFM5ZTljbWRXQmJI?=
 =?utf-8?B?MVowY2gzYzJnSEtieWZWdG1wc2pqRVUvSU92dW1WOUphMC9DR3hWTGhmZlkr?=
 =?utf-8?B?MEh0eEtnUXJCRW9ucFN1QkJvM2xGTW1OVFNOSkk0WTlrUmF0R1NMU3BldWti?=
 =?utf-8?B?cGQrdzNqdnRvYjQ1M3NZSEd2WXFDcVhrTlZhNnJHRFlDdG9hdURMS0hsR29T?=
 =?utf-8?B?UGU1Y3lUVXdGdkUyRGhBYjdMLzZzcEVLdXNHOGVQd1BvRlE1eDdvZFBqSjBN?=
 =?utf-8?B?WGlETm50T3Bpdy9PUWdwampBUGsva3hNcFBOMHpHWGxMdThpbDR5bEZaR0Zi?=
 =?utf-8?B?enYwd25GZVZ2ZnFkZXQ5dWswZWQydmc2alAxSTRIR2c5eXlwdFV5V01iRi8w?=
 =?utf-8?B?U1JaNmptMEhxbXJQUTRWbzlJWnl0T0ZvQlFDckZUZ3JTcWowWk9sOElWN3Vq?=
 =?utf-8?B?MXNaeEhMYjJMSjAvSE5QeFNnc1M4cm0xVUYvWmE2RWE3bTN4aWVZWnBtSCtM?=
 =?utf-8?B?Vm5LVHpiZ2t5ZUJmN3REMG15NkNLM0xUNmw0d2dLZXgvakJBZVFDcFFzblcv?=
 =?utf-8?B?UWRoWER2MTZGQzJCdUZCVCtUQjVtalBzMWdYVHFvME8vZEVEeWlZZ1lnRG9i?=
 =?utf-8?B?cjVHdnROV3ZONUZNK0szQXZjY01DdTFOWEpkZHlsT1JGWjBLaC9URUZEejJS?=
 =?utf-8?Q?Dz7DxmISzeUMIFKk=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c358b3a-7b02-437c-72ec-08df5b7df753
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:07:49.0605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EI2gltbqlTZZllrStNwV6KLa2rapnZNylVS7yF4VELqyxF3fR2vNc9OBrclTKwzpLKX257YD9LBNYC/+Y3EsTE6fdrFR+5XBDj1eGL5v9Jw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3910
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 14:08:00 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25422



On 12/15/26 5:23 PM, Jan Kiszka wrote:
> On 14.12.26 15:12, Quirin Gylstorff wrote:
>> The negative software update tests expect swupdate to fail. The LAVA
>> test shell runs the steps with 'set -e', so the non-zero exit of
>> swupdate aborted the script before the result was checked. LAVA then
>> marked the unfinished test run as failed although the job did what was
>> expected.
>>
>> Ignore the exit code of swupdate and report the verification as a
>> lava-test-case with a pass or fail result.
>>
>> Also in the corrupt swu case linux.efi does not exist as delta updates
>> are used.
>>
> 
> BTW, why didn't we notice this issue so far?

We have a error in the xml test report parsing. We only check if 
testcase with the name job has an error.

I will add a patch to series.

Quirin

> 
> Jan
> 
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   tests/templates/swupdate_corrupt_swu_artifact_steps.yml | 6 +++---
>>   tests/templates/swupdate_corrupt_swu_steps.yml          | 4 ++--
>>   tests/templates/swupdate_same_uuid_steps.yml            | 4 ++--
>>   3 files changed, 7 insertions(+), 7 deletions(-)
>>
>> diff --git a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml b/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
>> index 043867e5..9a3893d7 100644
>> --- a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
>> +++ b/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
>> @@ -6,7 +6,7 @@
>>               - cpio -ivd --directory=/root/swu < /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>>               - dd if=/dev/zero of=/root/swu/cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update bs=1 count=256
>>               - cd /root/swu
>> -            - for file in sw-description sw-description.sig cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update linux.efi; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>> -            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
>> +            - for file in sw-description sw-description.sig cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>> +            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>>               - cat /root/swupdate.txt
>> -            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; then echo "kernel file corrupt test verification successful!!"; else lava-test-raise "Fail job"; fi
>> +            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-test-case corrupt-swu-artifact-rejected --result fail; fi
>> diff --git a/tests/templates/swupdate_corrupt_swu_steps.yml b/tests/templates/swupdate_corrupt_swu_steps.yml
>> index 3cdb7930..66321b0b 100644
>> --- a/tests/templates/swupdate_corrupt_swu_steps.yml
>> +++ b/tests/templates/swupdate_corrupt_swu_steps.yml
>> @@ -4,6 +4,6 @@
>>               - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#architecture#.swu --output /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>>               - mkdir -p swu
>>               - dd if=/dev/zero of=/root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu bs=1M count=5
>> -            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
>> +            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>>               - cat /root/swupdate.txt
>> -            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then echo ".swu file corrupt test verification successful!!!"; else lava-test-raise "Fail job"; fi
>> +            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else lava-test-case corrupt-swu-rejected --result fail; fi
>> diff --git a/tests/templates/swupdate_same_uuid_steps.yml b/tests/templates/swupdate_same_uuid_steps.yml
>> index 83290552..248c8606 100644
>> --- a/tests/templates/swupdate_same_uuid_steps.yml
>> +++ b/tests/templates/swupdate_same_uuid_steps.yml
>> @@ -7,6 +7,6 @@
>>               - current_uuid=$( cat /etc/os-release | grep IMAGE_UUID= | cut -d'"' -f 2)
>>               - swu_uuid=$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=' -f3 | cut -c 1-36)
>>               - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
>> -            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
>> +            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>>               - cat /root/swupdate.txt
>> -            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then echo "test verification successful!!!"; else lava-test-raise "Fail job"; fi
>> +            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-test-case same-uuid-update-rejected --result pass; else lava-test-case same-uuid-update-rejected --result fail; fi
> 
> 

