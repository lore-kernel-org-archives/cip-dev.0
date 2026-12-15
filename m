Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.27])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102837.1797349322605038506
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 07:42:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=qqCLPSNV;
 spf=pass (domain: siemens.com, ip: 40.107.130.27, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/NXSNeJeFfspEyWroM1BLxLd4i6ioDkXDAIKUpntU/AZrsEShbwHhOVDS8y/QcdpEn1sWch3bXiKWPdz28HhCoW78NsEkmcGuJ7trOItIsxXdOiXaZOdnhM7CCAYkASXkOdWHIzHr6O+kGuYTQ+ydZpTgpbBjhmLHLNgBVG/4XVeZzdEG+NEvPxfBSYWtKSgEOjFZ2a4Io7kcqn2JugnY5G9P8x1CkhOi9jPOcQ8zfXloaCoTvFg7AddxHbOzlFQXl+651X2yYq3j5eBKoFEkygCX+RZpmb5CTN67d6puY1hrfYnHtR7iWoLPEohLaSUZGoVYWbpKxrjQa7mNCo4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WaXbMJPOCxS88JlYFiCIpqEBUKRcerBBYDA9WR9FU4o=;
 b=bCMlvaCNGXIanhBHqXhTFPoowJnunq9RS/JWOmBAxuGz+xi1qOChIKmkpMo3mqemiUiUakdnwF+Kn81qufKrk3T69ADEHjXmJ5A9l0rE7P3oR0ENmCrbV5l7qw5shgSfwgvFt46IF9A/NRL5TuKcka8aNOgaJU0JfU79oDS7j6mC7wA4Hlk1IUif2u8kGdswVGPuXynopBCS+8CFHldSE2jot2gHwGiqz8QnIn/3DeTl8HglC9lwVcfihmxLjDdb0+pO7o5C5S9Cao7YWZvx0u8NuWT4fKeaqRXDXGM6NAO4qv5yECLz5loZRoCMW77Kl+4KEG/iC7rMp83ga7HtRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WaXbMJPOCxS88JlYFiCIpqEBUKRcerBBYDA9WR9FU4o=;
 b=qqCLPSNVGC1JH7EiM9ysnZ31EyxqY8qBVG8nrQe2sYsC3QptPJ8RhPFN+bprgFj3tOT7MGV5lrqhcQ8ute6DBWtsUqPbzu6aaaJeDsGjlNCtciweO/fxtU7kjVrkYQw/kBTVXROHv0XIwEvvN4PPWizoofUcoXSvfVsyXJhDwg7B8+w0AL8J1xkT4uzEE5stjt4fpKLuqPd4x+YzkLTtmXJLKEjd5lCIOlNnROt9YJu4fkwU/0ej4WhPT/H8pNKVL1bob94Osxkg+PizIVuaMyhaWqZAPaedqAZSk8hRiNtgT4Q4alLkZtRKpWyEY64l4CnbzkJb5Js10lb4/MT5AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS2PR10MB6543.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 15:41:58 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 15:41:58 +0000
Message-ID: <466fd2ee-4bd9-4d1e-8b47-abe29aed4ef9@siemens.com>
Date: Tue, 15 Dec 2026 16:41:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 4/9] ci: allow building the
 lavacli container from a web pipeline
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
 <20261214141246.1443907-5-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214141246.1443907-5-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0241.namprd03.prod.outlook.com
 (2603:10b6:408:ff::6) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS2PR10MB6543:EE_
X-MS-PublicTrafficType: Email
client-request-id: ccb694b9-b152-4b73-ac08-20dc0ef44d94
request-id: 0a1f74cd-f1c4-498b-fb61-08df5ac1f43d
X-MS-Office365-Filtering-Correlation-Id: 0a1f74cd-f1c4-498b-fb61-08df5ac1f43d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|5023799004|11063799006|6133799003|55112099003|22082099003|18002099003|261021121427099003|261102130727099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261022115727099003|261026140227099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: XFulANtYCBXy3vpl2Ug+lNnxTYaH5cvhHub4U9E86YzHB/f74K1rtwkWXIL7DYoM3XLpObwehCfIvwcMAbqVHGJYpO8O99AK0bIHCcNdJfStzvHizYKpdazCsiX6KinRrht3eQsbSwMDAb2ZkR9UpaLtUucYd9DFExQdJ0RnS5RHUq0Cy5fQ1wh4SYiSOLv2a2emDnxxnJp8ivkJDdNGrfrRTeV8AJjUHPXAPte7pPPAgN/9GTDdVa28L1OjaghMDftctOfN9ZnNHevUvN3jqeghbjjgSlaWQjD/CLLg/QEfz5Z3f5iDWIvOT3nMZ7Y4YZQXXPeMyrByTHwL2hewuMTzdVOMeQ+QxLoWKLKBbK/7YA0NDfM83jv6UrmQLCyYOQKV8Mm2fqdbsBfuDb6cyWnRZjTTR9VbEJS9sGQG0ginO/L9MSSA4kLdLOfZg/CHDR6YRWGkTKkwedBBehDGNAg9gNJcL6j2GnWESaPDzxQ5N8QyC+DmlSsfujeBG3/PUdRQ1TzfMJloGWNu4onSMJGHXFvaTRovTJAeE1UmCwxHVslc4+J1nLS6UjZzJoCqRY6y+kwCAAsjNOzhZsNE6tCbRhkbWbXQFCZfR0v4mPg9Gw73Z/jtB9P64Y4F2QO0/JH9N2E4ZZ9sFi4eNL0+6wazkgOgnzUPh5XTCYyl13M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003)(55112099003)(22082099003)(18002099003)(261021121427099003)(261102130727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026140227099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkdseUJpNTFObHhXNHR4T0pBRmRhdUR5VC9DRVhiRStjVEFKcVAxNHlnVG9o?=
 =?utf-8?B?bUdrUlhwK3ZmNlNIMEtsSFZaa0dlaEsrK0RzR3hrVlR1dHliR1hxbDdsSG02?=
 =?utf-8?B?WUpFMEtRdzA5ZTQzYktTWlNRNk5RL0hHZitZTFh5U0tqcURKWVMyMmZvNzl1?=
 =?utf-8?B?Z21iSUd0ZG5GK0pYZVRSRmEwSUtNUGZ3ZmFvVjAwMXRIK0lrN1h5UDNjRDRJ?=
 =?utf-8?B?MzJZYnpPQU54U0RrTXZKM3NJZmp3NWhOU29tN1F0NnZJUEJMZmNwcVNBZlJ1?=
 =?utf-8?B?V1prRWhYU09HbGtBcHlHUUQyRUJzNkxsRWh6UGxwbTF0N2I3NmVpQmtIUi9J?=
 =?utf-8?B?U3VhL2dPRlJKNE40eTJLVUN6MlpCWTgwMXVaNldHWXFtbHgwS0hQT0dDK1U3?=
 =?utf-8?B?OUkxeU4wRm1vOU1oSmozbTNLSm95NzIxWG8wcFNsRDNBQXZtbWc2U24zcEVq?=
 =?utf-8?B?WWtYQ3dKc2RlQ3FyWkRLalNDYkJFS2p6VnNNMnFiRUpHUHhTZzlIMmtHUmRT?=
 =?utf-8?B?NHgwWmVYUzJ3blBiOTE1dWIwdDRDL09EZjh4S2svUGtjeFRoT3g4OElTY3l5?=
 =?utf-8?B?eDFuOFVTdkZ0NmkvSFR4QmUyOCswNTFjcGVYeEl3YWNUZXZFVzBDZlduYTdS?=
 =?utf-8?B?MTBFVEJqNEN5UjJLT2FELzJMbEVXd3ZIR2oydXRrQUY5dXNONGFrejJEKzJ3?=
 =?utf-8?B?bzRNQmttL0RYSDJWaHNWeXVWaGJUcE9pQnhHRWNTUXZGdDE1WVVqb1hqZy9B?=
 =?utf-8?B?OEkzVENEbjBCSVZxYnpvTzVYbjRZZjA0WGtCUTJ3SmZNWjBpcTFKK0pCUmw2?=
 =?utf-8?B?a0ZyMnVVa0xSVnpSVEJ1OFZrVThweFlwZkRLZnRmMHBraDdtekNnUmxoQkRJ?=
 =?utf-8?B?eTBDTFNFa3V4TU5rSXFXdmpoSmhScU40Zm8zb3cwZWFyZitVb1pWSVBWTVZN?=
 =?utf-8?B?VHMxTExBMDU1cXlWSnduN201U3laK1VLMDdMaDE5V2I1ZFh4Z3l0M2N6S0xx?=
 =?utf-8?B?T1VsbzVnR2lTT2N5SEg2WWZJNDlQTTVHNkVRaDdzdWhHb3VGS25JYUVRODZw?=
 =?utf-8?B?USsyQXZseW1ESElzNnpWYkZsVTllcUQrK3dCM0ZsQ1RBREN3UGN2T2Y2WlFo?=
 =?utf-8?B?UzBCL2FDZHJ6TmUvQTdpYmZHdkg5RkxyQ21QWThSQUhoVzVKVVJzRG56bWVS?=
 =?utf-8?B?cTVBR1hDdnQ5Vnd5Yk11RXlUV3BSZUtzeVk0Q1o4Q0ZmVXA4MUl0YVpmT1p0?=
 =?utf-8?B?MUFVYmhGTTlWSFlGcjQxS1Rwa0N0b2ZxYm9CSE0reXJYNDZldzNzK3BvQXNm?=
 =?utf-8?B?Y1JTeHd3VFhsYitiNk5FUis5MVVmK2c3MGZodHJiTGFFdVRqd3RGclAzKzQ5?=
 =?utf-8?B?Q05hK25pQU55MnhSeW9pblM0VnlGRmxVVjBMdEdrVXVLVGh5YXdJUHFOY2Ry?=
 =?utf-8?B?M1JkbDJHaFcvVWtCVzVYRTRZbEJ3a2pHaXFjS1VKckcxb2JDaDEySGltQzdw?=
 =?utf-8?B?R1o3R1pqSTV0YnI2NzNUcTVSa3JKMlQ2SU9VaFhCeWJpa0hWZ1ZFSXFBZlNh?=
 =?utf-8?B?QklucCtoY3k3QWJTU2toODEwZFVnN2wrbnpLMkR4REZrczlLWEVhUUIxUVpt?=
 =?utf-8?B?b1IzeTdMN1RsYmZYT2I5ek9uTGN0RElpRWZ4RTFYdVlmUkhWaGdlaG1uSmZF?=
 =?utf-8?B?YVlNUVZWK0IrZVdZdjJvV0pSelpHYVRpZVBBTGlMSzhnRW5LNlZCeFFxVG1p?=
 =?utf-8?B?Q01DS3pxczM4OWNZK1BnaVlUZzNLTEY2K1pXWHNWUnFEem4xRUZNZTZNeDR3?=
 =?utf-8?B?RmRDV0dzSGlLYjVjZWw1dnlpcnZNVlN6N2MrVjNjckc2WnN0T01EN1FpdDEv?=
 =?utf-8?B?SXJQV2s1Y3AxaGRFbDRyYWgxR0ZydndlblAyejc3TFVzeHVVZFloWnVPTlRJ?=
 =?utf-8?B?RDhWMk80YWRHMlBocjNXT09zU3ZNR3l2YU9VQk1wRElYMVY3MnRialp1R2dO?=
 =?utf-8?B?ckpJM1lJOWV1SzhSZEZXRThGU2dncExBcFR4VnZZT0xiRmxrZDQvaHQ5ME40?=
 =?utf-8?B?Ry9MLzFWOXNHdm9QNlp0K3FaSlMzczlDUUhxeElMTmQ0MktVRC9jUGloQVdE?=
 =?utf-8?B?dDM3Zm9ydmJNNUpHVFpUaGFrM093eFNadGp5ZlBrNkg0UTVxK3JmcE90Q1hX?=
 =?utf-8?B?dlp0WGliQ1gxMUZzaEV5bk50U3c1Zno2QkNNYkhlUGpOSy9JS2lUWjBNckZT?=
 =?utf-8?B?OURsNURkODM4ODduV0FQL3IwMWdOVFVXd3NaL0pKNnBxdHZuWjl6VUNjN1lu?=
 =?utf-8?B?Q1BIdFlHMFU1YjZMYk9BZTZWNUxaZDdzRWVHaHRlelloczh4L2xEQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a1f74cd-f1c4-498b-fb61-08df5ac1f43d
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:41:58.3434
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QPCfCjcXszMLhojOSz9D1PS7olSx5IUEjqh4qJsHzPm8ktBM6FfKvfNvKatgE+OMtnL3BznV+h1+YaqlRA5tTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6543
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 15:42:12 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25411

On 14.12.26 15:12, Quirin Gylstorff wrote:
> The lavacli container was only built by a schedule with
> LAVACLI_CONTAINER set. Also build it when a pipeline with
> LAVACLI_CONTAINER set is run from the web UI, so that a changed image
> can be built before it is used.
> 
> A web pipeline only builds the container. The hidden job
> .skip_for_lavacli_container holds the rule that skips the other jobs,
> and every job with its own rules starts with it. Scheduled pipelines
> are not affected: they build the container and still run the builds and
> tests, so the scheduled runs need no extra variables.
> 
> The shared "latest" image is only built from the default branch, and a
> build with an empty LAVACLI_TAG is refused. If "latest" is requested on
> another branch, the job lavacli-container-refused fails with a hint to
> set LAVACLI_TAG instead of running an empty pipeline.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml             | 36 ++++++++++++++++++++++++++++++++++++
>  .reproducible-check-ci.yml |  2 ++
>  2 files changed, 38 insertions(+)
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index b560fc85..6e977d11 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -49,9 +49,19 @@ default:
>      - export AWS_SECRET_ACCESS_KEY=$AWS_SECRET_ACCESS_KEY
>      - export DISTRO_APT_PREMIRRORS=$DISTRO_APT_PREMIRRORS
>  
> +# A pipeline started from the web UI with LAVACLI_CONTAINER set only builds
> +# the lavacli container, see lavacli-container. Every other job starts its
> +# rules with this one. Scheduled pipelines are not affected: they build the
> +# container and run the builds and tests with it.

AI verbosity... Please avoid or at least make much shorter.

Good code is self-explaining and will not leave forgotten comments stale
behind.

> +.skip_for_lavacli_container:
> +  rules:
> +    - if: '$CI_PIPELINE_SOURCE == "web" && $LAVACLI_CONTAINER'
> +      when: never
> +

Maybe worth to consider if we can use templates for more rules ("if
$CI_COMMIT_TAG..." - or whether a single template is enough for all cases.

>  .build_base:
>    stage: build
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: $CI_PIPELINE_SOURCE == "schedule"
> @@ -375,6 +385,7 @@ build:qemu-amd64-secure-boot-buster:
>    extends:
>      - .build_base
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $CI_RUN_UNSTABLE'
> @@ -426,6 +437,7 @@ build:qemu-arm-base-sid:
>    extends:
>      - .build_base
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $CI_RUN_UNSTABLE'
> @@ -476,6 +488,7 @@ build:qemu-arm-base-forky:
>    stage: test
>    image: $LAVACLI_IMAGE:$LAVACLI_TAG
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: $CI_PIPELINE_SOURCE == "schedule"
> @@ -801,6 +814,7 @@ test:qemu-arm-swupdate-apply-same-image-swu:
>    extends:
>      - .test-cip-core
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $CI_RUN_UNSTABLE'
> @@ -842,6 +856,7 @@ test:qemu-arm-IEC-sid:
>    extends:
>      - .test-cip-core
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_COMMIT_TAG
>        when: never
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $CI_RUN_UNSTABLE'
> @@ -941,6 +956,7 @@ cve-checks:
>    script:
>      - scripts/run-cve-checks.sh
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: '$CI_PIPELINE_SOURCE == "schedule"'
>        when: never
>      - when: manual
> @@ -965,4 +981,24 @@ lavacli-container:
>      - buildah build -f scripts/Dockerfile.lavacli -t $LAVACLI_IMAGE:$LAVACLI_TAG .
>      - buildah push $LAVACLI_IMAGE:$LAVACLI_TAG
>    rules:
> +    - if: '$LAVACLI_TAG == null || $LAVACLI_TAG == ""'
> +      when: never
> +    # The shared "latest" image is only built from the default branch
> +    - if: '$LAVACLI_TAG == "latest" && $CI_COMMIT_BRANCH != $CI_DEFAULT_BRANCH'
> +      when: never
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $LAVACLI_CONTAINER'
> +    # Manual build: Run pipeline in the web UI with LAVACLI_CONTAINER set
> +    - if: '$CI_PIPELINE_SOURCE == "web" && $LAVACLI_CONTAINER'
> +
> +# lavacli-container refuses to overwrite "latest" from another branch than the
> +# default branch. Say so instead of running an empty pipeline.

The majority of the message is printed below anyway. The last sentence
is the only information that is not obvious:

"Warn loudly when the requested container is not built."

> +lavacli-container-refused:
> +  stage: build
> +  image: debian:trixie
> +  tags:
> +    - small
> +  script:
> +    - echo "lavacli:latest is only built on $CI_DEFAULT_BRANCH, set LAVACLI_TAG to build on $CI_COMMIT_REF_NAME"
> +    - exit 1
> +  rules:
> +    - if: '$LAVACLI_CONTAINER && $LAVACLI_TAG == "latest" && $CI_COMMIT_BRANCH != $CI_DEFAULT_BRANCH'
> diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
> index 10452ccb..d14dc2ec 100644
> --- a/.reproducible-check-ci.yml
> +++ b/.reproducible-check-ci.yml
> @@ -23,6 +23,7 @@
>    tags:
>      - large-rootless
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_PIPELINE_SOURCE == "schedule" && $REPRODUCIBLE_BUILDS
>    script:
>      - deploy_rb_artifacts() {
> @@ -56,6 +57,7 @@
>      - large
>    stage: test
>    rules:
> +    - !reference [.skip_for_lavacli_container, rules]
>      - if: $CI_PIPELINE_SOURCE == "schedule" && $REPRODUCIBLE_BUILDS
>    variables:
>      GIT_STRATEGY: none

Why do we need those addition for the reproducibilty pipeline? Doesn't
that already limit itself to schedules with REPRODUCIBLE_BUILDS set to
true? Looks redundant.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
