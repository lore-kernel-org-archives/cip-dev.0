Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.2])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24152.1796918774823922583
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:06:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=aVgzK5vR;
 spf=pass (domain: siemens.com, ip: 52.101.65.2, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nma+CvqjeXs073u6XfWMmT65TJNbLr2+Bsv/IWCJwlEYOd2vxoJ68fFDd/hSB+dYUUz+K9KU7Annd4yXUgsY41myAtJAt2UeVm6e1iS19jxfoYiVPP/OGyKr4J0YcEsIqccooNM+t35jS1pqAKgdtH4FJ2F+FDYD8YzrNd9T7XSkZPAJOVjHep4klD8lPGzBHWX3kCAID3mKzqPLv8rzioUEhll/UNBrrqAllkcXpoLwc5gSIerD0K4cjQlzckxT8qtRP3nCF0xDAajIHHG7nOR0UqVd7a+kloWeMkOW+qxRCtbjk89fNzrfzJkrZTOTSBUfOeI8zUzKBgNOXd4tJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EX6XpiaeZimsXNm1wrmHezCj6wBh5DJ43x3OUaQVbW0=;
 b=oY8qaMmsBprAb085MHehB4mqYA8W9Gau/NVKaWl2Cw2XWrdHpBu7/D4ceZ9tdF2e0wH87otjM8tbUqTmr1XggvnEQZVOxZ6NLMHdzYgf/3pxiSkt7L+oNobg1cyInOEX2HId5Zo2rjKGz/STEdl9nIttd+5j/ZayNHakwPGniSb8tbAifmgM5wtfN63ihpQLr1D4jir6jHe6QXQucTVreA4UO8LTaZSZu2lVA5bkBn/hi1TUvjjD8dfKiCWFj4phexGoyCvE4P94DQ/U/+e9zCxnto/2IbEi8L/odVkk808iTG8JLGaqo4mkrCgHbHmLuZeEJlwtOxWBYyP2y2pmJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EX6XpiaeZimsXNm1wrmHezCj6wBh5DJ43x3OUaQVbW0=;
 b=aVgzK5vR7OSUj63wrLs4ntHNhgJseZUlPI7ngN7o1eh3tfON87WoruP2L79as0FYWSC4SqFFmVd6h3jSbGul+8op2Qcxt0WcZJJbqXs2RKaNjITYc+kWTDaoPzmfF3b7jvXsiWr7CfUVgdpsu/SbRlNDCKAAwrhXkiroiNogi2j2bpQ0by3YvAx1/v41g40xmZLqXl45gJUYTDuhOehNDe68NxNTRFpe3TlbeJ5G7pGhF9A+YMlPdsabAq2zapESC/As1e34k52DX0qHrHQfPNx8q9QxWAY5CFGveZw7DLsv5JErplW6lyg0jfcW+tQaDyl1Hx9T3Qx9xyGpI7n3PA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VI0PR10MB9517.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 16:06:10 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:06:10 +0000
Message-ID: <11d8c363-786b-49cb-964b-055f2753d5e9@siemens.com>
Date: Thu, 10 Dec 2026 17:06:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 10/10] tests/templates: do not
 fail the test for an expected swupdate failure
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-11-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-11-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0466.namprd03.prod.outlook.com
 (2603:10b6:408:139::21) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VI0PR10MB9517:EE_
X-MS-PublicTrafficType: Email
client-request-id: b02db010-82b7-467a-969e-9b3a1b2b3b37
request-id: d5a433e9-e78e-482f-17d2-08df56d781b3
X-MS-Office365-Filtering-Correlation-Id: d5a433e9-e78e-482f-17d2-08df56d781b3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|55112099003|261026130827099003|261022105027099003|10067099003|56012099006|261021133027099003|261021135927099003|261102123227099003|261022113327099003|261021121427099003|261009223027099003|261022115727099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|261026121527099003|261021130227099003|261026135527099003|12006099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: oSrs+Ioq23PNxE9LKJuH60dnjNND62e7R4UX6+xFTHN0zPlqUKoGkTBMXqAIVD/+kEbtjbsPBU7hPqiKSklMXlRddbTavWdHoep6xvrp1bYqLT+jFDZUkC1Gb0Aho/AodJmmobdCnSCD1GO/ABkgRQfqMQi+0gJ4zw5W92chtDT9deU6MpYcVUKGFwU0uO/MuozR/ET7zFPpN9CsZGr2cOW4V5T4KQEAujzmrgY2YpcYAKvQ6APCHpTHMhUi+q8mqtLhQqXn83dftAwjZNj4DeCY1QK8KFYrdSbAZp6tqfo1+QKQXLex0jRE1KCfPZdA7ZDjcYuyjF2b2JgK8/ChBXStiMajUqCKAKzfnoy7xWWp1rgM5nnnCMDSUW70phIKN6hP7F/nT+tF5b5doB+m/7CH1sgBYO7TY1Mh5BvXMc4Y5XY2fD2ak06LaDdrzo7GNoA5VIy0CXLK1CY6MFz6yVxVVVm9K0qpFxcm6cZuYD45LurTjLsWtDjSKGZIzpTZdzWMukKmARq82OXvJvk0UC12AX1e1X8ZxBjb0EmmVG4JwYo3Ae1pSwdGkac8nageRd3eRpB6Xzztqn/KkHPRR3AI/HR8m2O4E+ohxvWn52QtSeZ8pW/1OswMR/koxbkj4UN7Wcct1unC2/d/DlDSIO2uqspvM8ff1J7mXAC6H2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(55112099003)(261026130827099003)(261022105027099003)(10067099003)(56012099006)(261021133027099003)(261021135927099003)(261102123227099003)(261022113327099003)(261021121427099003)(261009223027099003)(261022115727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021130227099003)(261026135527099003)(12006099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3lkbHE0cCtyRThXdzF5aDdhWVdBNzVCeGVLaXZZN0dNWi9MRzMyZUhjZTBQ?=
 =?utf-8?B?Wmx1QjZkSVpJOXdHdC9mMVZLNU0ycVdGOVBad21pT2ZOYzJiRjVPT2hjeG1B?=
 =?utf-8?B?V0I1RDZyOFlNQ0Z2OHlmbndzOWdib1Z5aldIckhkM3VTbFpaTHVaaE1zWndj?=
 =?utf-8?B?bzJyUkF6aGFxS3BIdVB3YTdTQmI5WWJTN0pOcTNIREwxUFQ5amNCVUNHV0ti?=
 =?utf-8?B?YjRlNTJCb25wMDRqNEdXbDJPK3hJVkR6dVlwOTNiMHBsN2ovSTEwbXRodXBN?=
 =?utf-8?B?KytmWEhFQjVNTCtSUmUxeHRTMk9oNFBBR1JRRmxmTCtOQWFjNDBGRHpYOEgv?=
 =?utf-8?B?akowY2VYU2ZzRjl2Q2Y2eUhRUjZueVpkbkdleFJXbkptOTJidTdnU2U1OWYz?=
 =?utf-8?B?aTJHMVpjV0JYeVh1eHdRUWdaNXc4QkJUcVd3Z0xlQmovQVlFaUxwd0JFYUtG?=
 =?utf-8?B?eVVDOEgyV2NKQUNiY3RES3RKclNHNW5WMHE0OVA1L1lHd3ZJUTZsVlpjeGpP?=
 =?utf-8?B?K2JTWDgzMmJ0c1VESEhNNFB5c01adDVSWTNaNG54bTRQcHZDdkZGeTVaSk82?=
 =?utf-8?B?bnQvZlVnOHdlaFNlbk5rcWt5Q1dKdkhpOFFqOStESVhmaVJUekUrczZNNHF1?=
 =?utf-8?B?bE5ITDRRc1k3aDZNY2FuLzVLTmxoUlZhcUorbWNvWndpQkpSejdnakU5RTNm?=
 =?utf-8?B?cWdqVjFQcENuNm16ZTBDSHVydHpHSWlmQVpTM2FRM215d0g0RTQyZUx5MEp3?=
 =?utf-8?B?K09QVFdGS2NyVDl1T0FrT1dIYjBkV2pFRE5pTEZpSE02RW5DdWtDdXN0R1BM?=
 =?utf-8?B?eXdrbEFZbFc2QWdYVkpVMzJCMU1Ndy82ZmlmV2xsaUZKYmwxVDNWeS94Q09M?=
 =?utf-8?B?aHZ1YytDdzRwcmNzRlRDd01NaWVlTC9EZGpBV3Z4QmhzN29ac0k0MzNvNnps?=
 =?utf-8?B?L3ZhSmNkcmY4OU15RzQ1Vk90QXBsTWhQY2VUNU1qOW9zZUdnUUVYUUpxRTBV?=
 =?utf-8?B?SUN3ZDZ1VmlDbVBpbXNmTVNzNzYyY094MDhHaHJSU0ROM2F2b1BtaUlSMlFn?=
 =?utf-8?B?Z0JmWE5aY0FaRnk5ajJWc0o2MVovUThuYldtOWlsa3NYSlp0THI5a1pUbzgz?=
 =?utf-8?B?SWRqZm5DTkRaMHNoVC9LbnZTQlUvV1M3c2lmZ3BpekVJdE9OWm9BRTZSOVYx?=
 =?utf-8?B?QmNSZG1ZK29wcW1BR09qMno2MW9jU0VXWDlGUUdhYWhpbE53aDhTK2J5d29R?=
 =?utf-8?B?Y3BJTmRvZEdkQ2VHR3U4bnJWYTg1NGZLbVYyZ0FnbDB3Z1ZkREp0UlN2amY1?=
 =?utf-8?B?bUEvYzZROG16NldodTNDRGozVkJzMG5tUFN2OXhwdUNlTEdLdzJ4MFM4c09C?=
 =?utf-8?B?MFMzdEFCbEw3UkRyaG0yak9GSElBRHc2dUNTTzk3QVk5SzVMS3BlektwYzFw?=
 =?utf-8?B?MTlvVXo5OW9iektZbFI2SjAyWGFNS0NJdWtnQzFOclFNOVN0V1BlZFpNWE13?=
 =?utf-8?B?SU12TWFPUEVYZmhNUzFWUzg2ejZVaUlyTllIL0pPOGkxTEU4Z3ZDelp4TGxV?=
 =?utf-8?B?Z1E2TXhYNVFYajRyd1hPaDd0cklhb3VqWWViajErQVROeDNBVFdKMWh2TzZv?=
 =?utf-8?B?dG04di9mUzJNcTdldUZxelIya0VUVmdmY1NYYklqd1A5bmJNN0pOZGJmbEpi?=
 =?utf-8?B?U1U0S3ZCQ3Y5b016Wlh1ZEZGSm4yNjJBL1VjUVJJNzdVNndWMS9yWlZqbHpt?=
 =?utf-8?B?R1pzZ3VXV29NUTZGTTlIbHRMb2RIOUNiMmpiR2R0KzhWRmhuUk5uRmJSZVl2?=
 =?utf-8?B?Sk9scE5sbzMvcEFodjZObk56dHJ6bkU0WEpIc24xTEY2MHZZSVNRY0NrenBt?=
 =?utf-8?B?eXNZMjg0QndjRkVmOFFRTElIYzlLYlVRMVh0dnFudUtiMUN6ZXh5SUJveTdK?=
 =?utf-8?B?TFJNbE13NW9EbjlqTUxwUkREeVg2UlhtSmpPREE0dDhHMGUwbk9vUmM4YzI0?=
 =?utf-8?B?NFEwNGlFY1ZqWGlHY256QkVKQ3VoaHIwcytkVzFuOXI3N3hQYjltL2VMQVIz?=
 =?utf-8?B?VlBpMVEzekhCZUdUWDRtWURKVzJZTjViVi9zekFwQkt6b1hJd0ttdHkydzg4?=
 =?utf-8?B?ejRuZWVzSHBlTE1jOUthZVpPS2FMaVhDYlM0eHJlWGVLczV6UUtxZ2pkdHBu?=
 =?utf-8?B?cGtFRDYyZVVNWllwNEpOZUc2amJIZEo0YnpNQXdhVGtER1NoczduSGpiN29o?=
 =?utf-8?B?QkdqWS8wTjJrQlVQOHUwbXgvT3ZObGdtVStkWVU4SUlQL050VTdBU1daUTl2?=
 =?utf-8?B?K2taUE9PcWtTZmc5eWl3Vmt3aENaMFZUSkJObTlyb28wU3N0ZS90UT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5a433e9-e78e-482f-17d2-08df56d781b3
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:06:10.5297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: buX8xoTSeeP754TIx6OxuzP6WbDJZpGEBdza1DsIxNyvQXb05bdPplHUPzU7PBlDmDFBCm51DiIP6dxJq7ymTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9517
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:06:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25329

On 01.12.26 15:15, Quirin Gylstorff wrote:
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
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  tests/templates/steps/corrupt_swu.yml.j2          | 4 ++--
>  tests/templates/steps/corrupt_swu_artifact.yml.j2 | 6 +++---
>  tests/templates/steps/same_uuid.yml.j2            | 4 ++--
>  3 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/tests/templates/steps/corrupt_swu.yml.j2 b/tests/templates/steps/corrupt_swu.yml.j2
> index c610048a..64b4ebf6 100644
> --- a/tests/templates/steps/corrupt_swu.yml.j2
> +++ b/tests/templates/steps/corrupt_swu.yml.j2
> @@ -10,6 +10,6 @@
>  - curl -v --trace-time http://$LAVA_DISPATCHER_IP/tmp/$LAVA_JOB_ID/downloads/common/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu --output /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>  - mkdir -p swu
>  - dd if=/dev/zero of=/root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu bs=1M count=5
> -- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
> +- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>  - cat /root/swupdate.txt
> -- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then echo ".swu file corrupt test verification successful!!!"; else lava-test-raise "Fail job"; fi
> +- if grep -q "CPIO Header corrupted, cannot be parsed" /root/swupdate.txt; then lava-test-case corrupt-swu-rejected --result pass; else lava-test-case corrupt-swu-rejected --result fail; fi
> diff --git a/tests/templates/steps/corrupt_swu_artifact.yml.j2 b/tests/templates/steps/corrupt_swu_artifact.yml.j2
> index 9a497834..62dfc271 100644
> --- a/tests/templates/steps/corrupt_swu_artifact.yml.j2
> +++ b/tests/templates/steps/corrupt_swu_artifact.yml.j2
> @@ -12,7 +12,7 @@
>  - cpio -ivd --directory=/root/swu < /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
>  - dd if=/dev/zero of=/root/swu/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update bs=1 count=256
>  - cd /root/swu
> -- for file in sw-description sw-description.sig cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update linux.efi; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
> -- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
> +- for file in sw-description sw-description.sig cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.delta_update; do echo "${file}"; done | cpio -ovL --reproducible -H crc > cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu
> +- swupdate -l 5 -i cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>  - cat /root/swupdate.txt
> -- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then echo "kernel file corrupt test verification successful!!"; else lava-test-raise "Fail job"; fi
> +- if grep -q "Image invalid or corrupted" /root/swupdate.txt; then lava-test-case corrupt-swu-artifact-rejected --result pass; else lava-test-case corrupt-swu-artifact-rejected --result fail; fi
> diff --git a/tests/templates/steps/same_uuid.yml.j2 b/tests/templates/steps/same_uuid.yml.j2
> index 404726dd..aef64ca2 100644
> --- a/tests/templates/steps/same_uuid.yml.j2
> +++ b/tests/templates/steps/same_uuid.yml.j2
> @@ -13,6 +13,6 @@
>  - current_uuid=$( cat /etc/os-release | grep IMAGE_UUID= | cut -d'"' -f 2)
>  - swu_uuid=$(cat /root/swu/sw-description | grep IMAGE_UUID | cut -d'=' -f3 | cut -c 1-36)
>  - sed -i s/$current_uuid/$swu_uuid/g /etc/os-release
> -- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt
> +- swupdate -l 5 -i /root/cip-core-image-security-cip-core-{{ distribution }}-{{ architecture }}.swu > /root/swupdate.txt 2>&1 || true
>  - cat /root/swupdate.txt
> -- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then echo "test verification successful!!!"; else lava-test-raise "Fail job"; fi
> +- if grep -q "'configfilecheck()' failed" /root/swupdate.txt; then lava-test-case same-uuid-update-rejected --result pass; else lava-test-case same-uuid-update-rejected --result fail; fi

Does this depend on anything in patch 1..9, logically? If not, please
move to the front. Technically, I can't apply this first because of
previous refactorings.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
