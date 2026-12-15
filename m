Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103959.1797351844284912538
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 08:24:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Coi7/MqN;
 spf=pass (domain: siemens.com, ip: 40.107.162.42, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rOQb1DCumoElRdNjK4RknCSY9PmGOTUCAVEI0OZ/RTP5JXTn5HLCNQVG2EKJueRMLuJbrPQUL6VR6LivhPqYZ8aECwN3nsj+UfTHuGVmJMWzl7LVNgkzU2hds0Sf8x/LCiY+IUlJ/WNkbi3L6O280sqEIFXQM2JfEVqRhEbRbQ8HbStSyd0dJ50L8hv6qpR0E04Yi0jTt8l1n2NPVjYB2kAKSMSE0jQxO0lTFMLsQql7bn0qeoqFfX7PbOOZ/DikhfzIiS28zaJ/zEkWzOqVeG+W+sct2LeuwfYr+3WnBJiW6mZwltxD28GI+XLlHVgd5Q+3q2BKgIs2HOvm80AnJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UV9XhjpNtLrzEWv7ooP7MsJIi5BdYAnTCkPjLF+eN0U=;
 b=ulA5U0CQg+Fx8c0uPHD6cnjDdqLvL9Bw3G22GgdmILy1QFYjlyj6hoFTVZfMlu/Frje1YKJKCXQTqqQmZnEfadmJ6TdfKaVgg8d9tkKl+Hn9yqelDNDlBtYjxrLatJJmszdPWDoMY2TiNaFKNSyDpBLlWfu44McXN6FC2H2qAwLJg2gXkSrFlJPTK3U0Wrh+zOj5aMq5FYr1xcf6UDUspMLEYcdNvXTQluQuYF7Aopg1R2oIsBAIVdMtlrchjKLLHDwBt7nKYMcdlC0dA3MJ88S5RV1gU/Qg8Xg7nw2PV+6eqXF70nI6OPGnU6xSAdhHdTkex5gZnBOyi0KVBZxX2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UV9XhjpNtLrzEWv7ooP7MsJIi5BdYAnTCkPjLF+eN0U=;
 b=Coi7/MqNhHq5DTc3Out/UvbVab7kwGHlyooXtrgW7acUHwpf6lnEeQ3MiSLeNXtVGFNS9xIjC0WN7QNfAUjBydjS7wlsexx/5ZvVHMap/YAy1FlI+Wk0ap+W5NLIiE/HQlTslgDrfIMd+uyucTbM72mgM8rMCDzIS1WEI+nmzD6FZCUV7jQt+rwecKD9bGwDfo6DJ71ajWoKbtmDaEnOjhNJa0F5ISzsxX+hoxSvbu5egSnd+wtGZw18Gv0zDOe9Y1pFomrmpEaM694+6fXpZdDyd4AbiWzx8On4mIQW2zsUiWshKeAIqgj5pSQ9xIyFIllidXS315S7b7qVKw2Kuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by CPHPR10MB383388.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Tue, 15 Dec 2026 16:24:00 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 16:24:00 +0000
Message-ID: <ddc2686c-63da-4847-8235-17beb18e991c@siemens.com>
Date: Tue, 15 Dec 2026 17:23:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 6/9] tests/templates: do not
 fail the test for an expected swupdate failure
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
 <20261214141246.1443907-7-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214141246.1443907-7-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0258.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b5::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|CPHPR10MB383388:EE_
X-MS-PublicTrafficType: Email
client-request-id: 892ed164-dc0b-4cad-991d-ba677eabac2b
request-id: ed07e4e2-3bcb-4277-de09-08df5ac7d37c
X-MS-Office365-Filtering-Correlation-Id: ed07e4e2-3bcb-4277-de09-08df5ac7d37c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|55112099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261022115727099003|261026130827099003|261026135527099003|261022113327099003|261026140227099003|261028144727099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261021133027099003|261009223027099003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: iVP693gufMdBR3GznR37HrLSunWaLGzvI+gbawsZcmLlzOkcBJ33cGCOV86toEzcdiSg0WZvYHCyChVljMGCt376eRlUsjH4j7ztX9scqnDijsQnhCGUoDqWtbvZDBjhRzjUTr0XDxu0tV1K4Q8+rB19E9XIlIHRpB78zvyel9uWUfw6Xq7kNa5U6wCarwkDm1sCZl/GNgtcBJktih3ZLvL11UO0IcW0VCV8kWMYx326EesqPywD2zZH16whL3IsVLPitj9/tDNf3+IJCr0bkX1tvN7t71sYQjKY7IDEzY3eC9EseFSaIYPydu/4rjATQUxjjpUNhh6VAkg00vqHamWPJEoBntEac5eWFJ1jiEmHccV0aKGbvN2x8Kn0ZA3mKQZKujKeZKFzkkreMP5jyre/FhvPDaCgpoMCOgsLbqoHhEikb+K7G2nvT5E7L4ngjUZYUUsAi4/noAPoiXeZzq9a1/FKwXT6wrxnhaDKoFHKtlhfJu+qe1dLsN3aZRWHRC0LBywU5runFldaKHVTP0vFbumHTFzZF4lt14dGhNk1IAwDjEzNpbeo0/K4fyA7DfVl7gK+l7UvnZGZT6m+q7vtgwNcTs5mdMg2WgzIOmRWWOwav6XgPi4vs+fL9Q/pbBVu4ozPt9u+KY5QqeIT3Yi6bC7HOSxFjtToediUAHk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026130827099003)(261026135527099003)(261022113327099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QzRwSTcwN3JLUXdTM3d0OEJNT0h2RzdOcEZwU1c3dzhRWnpmTXVMUDFVSTlL?=
 =?utf-8?B?eDRnRmJOUXlUcnBMbFowSWkzRGFCVVF2RDdoclFWNGNiZkpDRlhEb1AwcjZG?=
 =?utf-8?B?V1doZTdpYnRFZGIvQ2pZakdncVBENVMzOGowS3JkR1JEY25MRUd3WTg1Ry94?=
 =?utf-8?B?VGd6d1Z5dVlSN3lETlZMRm93R3FUUVBod05tSFRxVjJNbUczK2lJUmFhSCtu?=
 =?utf-8?B?aUVVZXNvUDA5WjBPS3d5WGREL2NPWVV2cXNOT0UrV08ybWNnNWl6clhxTGFV?=
 =?utf-8?B?WjZoVVJvNzRiczExMWRLMHY3Y2VjWmtLWFYwa1RHK0J0WXJINm9RMXdEWUlR?=
 =?utf-8?B?ejdiVFA0eWViOC9Bb2JFSEZpTUxKREFTbTN6NUVxOWx1WXdvY1NXQmJLU3Bq?=
 =?utf-8?B?aE9BTTh6M0JMVHBxb3BIdFdUbkVGR2p3aWRhc1Bkb2RzcWtaV3FWc0xrYlJY?=
 =?utf-8?B?S1FJUU9vazNXNmk5VjBXRGpuNm9Zb1hqNEVRUUJuN3Z1b3oyWXFoMTFWbzZN?=
 =?utf-8?B?cTFUanE1MWxyWDB0b1VEZGZtVGxaTTFaSGRJNGdwK0pDc2tieUd2UVZOZDNW?=
 =?utf-8?B?a25uUjEyNzV4dHNXVXBVTWRwUUxqbkswWDE2T1JUWnVPbVY5WnJDeHZFTlBP?=
 =?utf-8?B?MExpd0dWV1dHeVBBT0xLYW01NWdVY21IR3pVcjdTQlBUelhyNXVVd2p1M2sx?=
 =?utf-8?B?dC83d1A0TGhCOUU2Z0NuT2FCcko5NkdMbDFhSzlxS1ZXZWpMMkVHcm8zYTZI?=
 =?utf-8?B?N21mNUtxUndIeWh0MzZqdGNvQy9rdzBDMFhBMG1Vbmp4T1VpRmlYU0dDZHR1?=
 =?utf-8?B?R1ZQQi9neVBuV05XVTdqaTU3Q0Z1MzU5WHQvdEliQ3hXU0dHekwvRmxTaTdQ?=
 =?utf-8?B?WG0zWUJqemtWOTA3OEdSYzY3cnFyZGV6WmRGdDN5ZVBuRTFKZmI0UXJpSXJO?=
 =?utf-8?B?b0JYQ0NpajFGV2hKaHRiUk0wYjdWZUk1SEU1TXRNbzl1RWNQRTFGaDlaNEcr?=
 =?utf-8?B?OExmeFBNME1aZ1l1SmJwcnhmSExFa2E3OVdOUEpQSHJhcGRxcGowOE0yM0VM?=
 =?utf-8?B?MlBEWGFRa3pSRHloY09FSlpTbmxjQXE4a0RSQ052NnRDbjZxeVBkMGZUbDhN?=
 =?utf-8?B?SW8wZW1qcVJibHV0WXI1emV3cFIwN05jRWErczZtVytrVU5FUHovdTlaeXo4?=
 =?utf-8?B?bWppWVVlazNyQythSVpGdlVLbTVJUTh3Qyt3QkVMaVNUUEtOeFNqZ3YwMUhD?=
 =?utf-8?B?WmlWU1pNRDJqeUtqU1o1RnlDb1RRbGsyeTFiSUN5cGx2TEQ1ejBEVnF2VExL?=
 =?utf-8?B?UHRTNWV5S1dreTg5ajdwQUdES0l2cGFHa3ZBQlBpOUxINHRIenJ3Mi9aREJw?=
 =?utf-8?B?NEhBTXMxNEtDdWFSK0JoZVdQTlVVeXFDLzF2K1Y5Y200cGFnOU42RjVzS29B?=
 =?utf-8?B?UEpJUjkxcElOck8ybWx3MEdOZXpCV3QzbG0xYk1XbDZVb0U4ZnhaWGxiWnZz?=
 =?utf-8?B?VzFpZjFjRm82Z3dIMWZldGZHREx3ZU9ZUVZiU25lV3ovdzRqRFJGNGh3aExT?=
 =?utf-8?B?WUhBbmtac3orTjlkaHQzQlNEeDhkQ0RzaFRJRkN6b1RROGFoYVBNMFhHSE1t?=
 =?utf-8?B?aVdmMDgxT09Cc0I0OVlsaXlKV3I4Y2d5YU0wWTlVL1UwNDE4VjI0NmNPTExT?=
 =?utf-8?B?a2lHemtkODFPSjVQUnJaTnQ0RmI3c3BnWjdQL3RKUkZOUXFDVDhFMTJDU3V3?=
 =?utf-8?B?U0QxV09QcERKQkVHN0FnMm5PQWtXTGdOK1drNVBMM0NyaUp1SnoyWVozT25r?=
 =?utf-8?B?YktKMUNrQUdGUmsrV05BWjRjZndibXFiRDBKa3VBZmFoM3NoT0lWR2JjRlU3?=
 =?utf-8?B?M1prdFJQaDcvVnpiSUozcW0zLzV6VXFTQ1RtZUxwbWVteHZGYjFBYStyMjR6?=
 =?utf-8?B?c242Zmc2d1crd2dRRFdnWFFLTDlrZk5NUHJGQWQwaGw3QTFnS1RKWGNjOXh5?=
 =?utf-8?B?d01rME9aUVRCellSQ0NGYmpFdFFFRE1kbE9ZVFBhWGE2ZE5nOE8wZThZWjZI?=
 =?utf-8?B?M0hqTzdralZaYTJIYXhKUUpkcTdqbmFEcVZVQWRpelYxUUJZVTI1WmZ2NHdT?=
 =?utf-8?B?d0ZzN245OFNMSVJmWVkyeEovWW80NHFteHlGV1pEbDIrU2FQTlhXLzBpZDdV?=
 =?utf-8?B?aXdIT2ZZalIxa3lBS0RURTlaanhnS1dIQnVVZ0krODBlL0VkeUFzalV3eUw2?=
 =?utf-8?B?QkxaeFNLb1MreWl3RnZWL1NiQWhVM0JkTFY0cUliQ29GNE95Q0Q0N0xVVHhY?=
 =?utf-8?B?eTAyYVY3MzJNQjYzNERKa0tqMjlmek9HZG0wR1hMVjJzV1QwMnN3UT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed07e4e2-3bcb-4277-de09-08df5ac7d37c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:24:00.3883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BPPyw5vpATxUbucxuL8H3tp1xjP0gBuCB2Ha5d95Jf8G3U6gIp3qwD5lxmgldWpFS5EJZTEmONy5kSQFiPeD0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR10MB383388
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 16:24:06 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25413

On 14.12.26 15:12, Quirin Gylstorff wrote:
> The negative software update tests expect swupdate to fail. The LAVA
> test shell runs the steps with 'set -e', so the non-zero exit of
> swupdate aborted the script before the result was checked. LAVA then
> marked the unfinished test run as failed although the job did what was
> expected.
> 
> Ignore the exit code of swupdate and report the verification as a
> lava-test-case with a pass or fail result.
> 
> Also in the corrupt swu case linux.efi does not exist as delta updates
> are used.
> 

BTW, why didn't we notice this issue so far?

Jan

> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  tests/templates/swupdate_corrupt_swu_artifact_steps.yml | 6 +++---
>  tests/templates/swupdate_corrupt_swu_steps.yml          | 4 ++--
>  tests/templates/swupdate_same_uuid_steps.yml            | 4 ++--
>  3 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml b/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
> index 043867e5..9a3893d7 100644
> --- a/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
> +++ b/tests/templates/swupdate_corrupt_swu_artifact_steps.yml
> @@ -6,7 +6,7 @@
>              - cpio -ivd --directory=/root/swu < /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>              - dd if=/dev/zero of=/root/swu/cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update bs=1 count=256
>              - cd /root/swu
> -            - for file in sw-description sw-description.sig cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update linux.efi; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-#distribution#-#architecture#.swu
> -            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
> +            - for file in sw-description sw-description.sig cip-core-image-security-cip-core-#distribution#-#architecture#.delta_update; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-#distribution#-#architecture#.swu
> +            - swupdate -l 5 -i cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>              - cat /root/swupdate.txt
> -            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; then echo "kernel file corrupt test verification successful!!"; else lava-test-raise "Fail job"; fi
> +            - if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-test-case corrupt-swu-artifact-rejected --result fail; fi
> diff --git a/tests/templates/swupdate_corrupt_swu_steps.yml b/tests/templates/swupdate_corrupt_swu_steps.yml
> index 3cdb7930..66321b0b 100644
> --- a/tests/templates/swupdate_corrupt_swu_steps.yml
> +++ b/tests/templates/swupdate_corrupt_swu_steps.yml
> @@ -4,6 +4,6 @@
>              - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloads/common/cip-core-image-security-cip-core-#distribution#-#architecture#.swu --output /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu
>              - mkdir -p swu
>              - dd if=/dev/zero of=/root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu bs=1M count=5
> -            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
> +            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>              - cat /root/swupdate.txt
> -            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then echo ".swu file corrupt test verification successful!!!"; else lava-test-raise "Fail job"; fi
> +            - if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else lava-test-case corrupt-swu-rejected --result fail; fi
> diff --git a/tests/templates/swupdate_same_uuid_steps.yml b/tests/templates/swupdate_same_uuid_steps.yml
> index 83290552..248c8606 100644
> --- a/tests/templates/swupdate_same_uuid_steps.yml
> +++ b/tests/templates/swupdate_same_uuid_steps.yml
> @@ -7,6 +7,6 @@
>              - current_uuid=$( cat /etc/os-release | grep IMAGE_UUID= | cut -d'"' -f 2)
>              - swu_uuid=$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=' -f3 | cut -c 1-36)
>              - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
> -            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt
> +            - swupdate -l 5 -i /root/cip-core-image-security-cip-core-#distribution#-#architecture#.swu > /root/swupdate.txt 2>&1 || true
>              - cat /root/swupdate.txt
> -            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then echo "test verification successful!!!"; else lava-test-raise "Fail job"; fi
> +            - if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-test-case same-uuid-update-rejected --result pass; else lava-test-case same-uuid-update-rejected --result fail; fi


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
