Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.68])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.104574.1797353211988582704
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 08:46:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=cjNx/xwu;
 spf=pass (domain: siemens.com, ip: 40.107.159.68, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q13JRumr953EndCLVHBmtZz89UoiRy2XZWFlBFghWzWXXgShlF1LD4SUrwjKiHZBqQxquHtlk17sWS/sVim8LMRmoWooxd7y4C0gCcymIm1H2juCa1ePIkhpyOrrOPsCLL7uKuMRj70CjHRmEAAH58g9sYSsCQYssqUVdo8KntKBNh3Om7miMfj0bmAs7XXPklsk6UCTOQiZALqarohsFIXjnrGaamQr7EwUx41bDpQd6wXvSxJIwK6UVQoW4mPsYnF02SYsy7QWAf2movQQXIfupqXcrzEivLCJgKryMKIMV5VVB12dEbq8ZLvnznCgU9CLC5SX8QQ1kzxLQiEK+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WemIm5ClhPvmj6Z1XjkcpvUs0u3bBeeQLgPF76VxQ8o=;
 b=OLpOyNWM/BhBZLM5xQv4e5S2tq/SCrzEOkOC0xartGxOVNn6r4hpqHZ3rrGnN9w64gM41VQHlh+IVQXTlSc6Jh50mxoLr24Ezqz2PnSqHwvFqnOAMEGXYKoZAp4+06Pj6p9vvdyQcbRDOQT0YpKnOkPe1bG9WqG1L8qvzr7HSwTGqlQZt3K3X1+5cgmXH3nHEnS/tvJ6M3qJVc9ieCA82TyYb999+TSuqa7fUmQaIf6o8hl/KGRiPu3sQj33NnSKtmdaTHRk3XGe7w4s36EprqMGWNzGBqixJKkPHLdY25prPE70b9KckG+BOZaLh0IRG1KFztxO8pj+CwTq0e+2dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WemIm5ClhPvmj6Z1XjkcpvUs0u3bBeeQLgPF76VxQ8o=;
 b=cjNx/xwui+ErnmEVjeu53Hk2kFNrkhloVC+gC68jKNdhvzLiGRuBKMZ20MaLOUSYOmZMArpK3Yv9YO4JyYcDY2Sstdx8/slo4C73GunUu6mT1dWM63awinab8+brE0FQhulQMQ5pDUbTwd04kQfkI9RXDvxRLpl5z+6yqQr08oXUKsnWbeT4OTFD92o9VbAG7j/2436vNABtOkQBejCwjMhchW/UGFfSK7BjkX3Di0ftDYRRtUMrzlpOrEOnm/vVLJ91Wja1Uh0GCfz6mo6GXBdSK+sIyWfNkBvm4Z1tCNzxSkhVZ9RN+tNiSVurj6gOnQs9LTRNsTl1svf1gNvruw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB5846.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 16:46:41 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 16:46:41 +0000
Message-ID: <b7e4f96e-8de6-4810-a0f2-2e08defdb04f@siemens.com>
Date: Tue, 15 Dec 2026 17:46:40 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 0/9] zstd wic images and a
 Python LAVA job generator
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0230.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB5846:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3531762d-a7ea-416a-a076-d15249fef0a8
request-id: 54edd820-bb61-4ffa-ccb2-08df5acafeba
X-MS-Office365-Filtering-Correlation-Id: 54edd820-bb61-4ffa-ccb2-08df5acafeba
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|55112099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261022115727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: lyNXWI1OcR6qEpvuaBisywOR+V7c0AQrmaWQ7dqHTkrKAbH2UYroQUwR6/dCXOkoOqrFaG5oea1ifBIANKPZ4ScV1Qf/Bd/ewgEuePj15zIn6JVaWVRtcubZaSqraQ2QF2aIPrcV2kMQTvyMp8t58awYWV69qaT0hbpYLlx66ZaxdB5lIHK6QJHDUvbfJ52wWlZFhHtm9cs9e06Ak3aXpfZU5XB5kqO7T5SiKdskJ5g8V2rV75+ceey9+erkk324XFayGc+CMAWAEwZ1Po0msIdMe0Zj5EB0rSqXT87BuYlv8IDsHq39Qc3N7Tfjm0k/LopHj8Ch2OXAmdqb0xRrxk+ed2tlP73d6mpoUROYDisU5RFdEZbs09OKprLgoQBSPuwVlt4puEp/cpH31I4VuDv5v7gXF6Sb7jvgp1DkLlLpZPSnjMH5TkQ/BCnTdOfYaJ33c2ZifPPMxALHXrqngQ92rrglGk4iv5/icQu04VGWZ5PjiDqfJ3apSYVeWKGNNxPWRQ//uinhi3xUKe6H34OJVjKU0Y8wPL0KvaULQXryd0hFwcMjrr4+VRw0xBG8kOoe0SeCSO+vWLZU426Ff44oa6xxC6UFbvMaievLm20vf8XxqHVrZq1IMtOwvMoHBtH0l2SG9wIadgUqdMKmUOoqtE+ZzNjx4CwMLIvLsCU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTQyVkFUMGYrL3ZMVTdtMjg3MlZsZWF0Y3R3RCs5ZkY5SWczLzI3cFNiSG8w?=
 =?utf-8?B?a1VLZWVWdjBqeDl2UWVubzdiYjAxTUo4WUJTc0t3OTRjcFhaeEdSc3FBRFoy?=
 =?utf-8?B?R2ZsR0FqL3Rlb2szdFovSjRvQWpxR3ROWWkvRXRmRzFuVzFlZG84VjREa1lU?=
 =?utf-8?B?R3FUNWcvSFpkTUxEUGdXaEUvWU9xK1k2YXZkU1RoUFduQkxiMHVpallLMWwy?=
 =?utf-8?B?UGFXNFgyOW0zcitkSzZGQnBZRXJaek4rWmRxaHpzOUZ2c2U4Z2RuNTd4MU9i?=
 =?utf-8?B?TThSa0ZJQzl2Q1Rsdi8vaEFkY1lMU2VGbzBNaHg5SC9oU3V5NFZ5cUNldTNx?=
 =?utf-8?B?OTZ3K25XSGRGOTR3SGI0ajQ0bUpZOXFHWXFBZ1NFdGUvSk1HSWdxL0R6VHpB?=
 =?utf-8?B?akkvS21LbHJvaTRNMDdZalBnNmdLbjRiMDNQeGZROXdxVHRwUDZUUlpPbDFP?=
 =?utf-8?B?TlMzV3ZBeHBhdWZLeVJLVmRuZ1V6TUZ0a2cvWkd2c1pJVXNSY3piMENxT2Z6?=
 =?utf-8?B?MjF0WGhacUxzY2lsYWIveStpVE01NmNkNWY4dy8wOTFrOTVOUG9XN0ZxczFM?=
 =?utf-8?B?ZTVkT3NGdzZQNXV3SG4va09LNTZKRGZxYzY0MEIxSFU1L0pmOUFYMkNUcmV0?=
 =?utf-8?B?NVZMbFJqT0hGNHh0VWxMSS9SREsyOVJUeWk0WEdzVXZET2RpS2dZOCtvVmd5?=
 =?utf-8?B?RFlzamJKYnBMZGsrNHlGN293cyt0ZUUrNGtaRWJwaElDSHN2OHlCNFBxalhs?=
 =?utf-8?B?S0JMaDNaRkJlaXpVQThNbDIrVjRhN2VHQlppRW40Wm1JbWk5eFRHUzdabWRR?=
 =?utf-8?B?Rnk3L1NuQ3BmZzZYdERmUHBpQUpETUF5MGdtQmx5N1gvOXpkYTE2QnBvRzg3?=
 =?utf-8?B?T0ZUZUpuWVpFdStuMFlFMVdsU29CYWtibmhIZjd2ZlpUWWZXcWN1ZmZPbklq?=
 =?utf-8?B?L0M0UWNHQndUT0Q2OHcxbVFZSU5CU0ZpZ0ZIc2Y3UUtjYlRZWDY4ZVJ4TUpP?=
 =?utf-8?B?Qk5FbTBOcHpWNjJtVXozVWpaQzdUUDVDSHdPMlFxVDZyTENmUExWOUxnVnNP?=
 =?utf-8?B?ZlNSVDVkdkJWSGZjeFhEcmh4Q1V5U3RuUVJnc1lrR2hKeEpJTXhhZldyUDRD?=
 =?utf-8?B?UDdPNmNGUllva0djbngxVE5JVzhXTDh0OHFvNG9nNkZhTzhlMEZkWTdod3Q4?=
 =?utf-8?B?c3pyYVJJaWxIWnVuZkdYUVBCRllKWjlEU3ZhYWdJbWtRNGdxWEx3RmdiUkQw?=
 =?utf-8?B?K2wwcXByOXZhY2c3Q3U0UHZ3MWVRWVdxUFhFcHBnalcrUCtDMFp4TUdON3pU?=
 =?utf-8?B?NmdSQkc4OW1tdWtpZEtvcTM0UklNT0FydzNKYzV6NzlwYy9reVkySU9WSTNY?=
 =?utf-8?B?OEZuZUtoa3g4RGVGMElvZlRldFVwOXBNemRkV2dadEY3OTZ0MDZzajJxRDFo?=
 =?utf-8?B?d2ZHMC9ETVZsdTdmdUsvOW1vTmhwK1NLZG1YcUdKQnVmOTE3TFZoVkZJWFo2?=
 =?utf-8?B?UDc1K3hrNFBhcWREYndYUHV5UGhKWWlvQW04eTZDSkJTSThWd1lNczZjSDRS?=
 =?utf-8?B?MzJ3bnJ1bXE1cmc5ZTN4NXkxb2ZuN3RPazlKWmc1dERtd0pZUUIzUGg2V3E2?=
 =?utf-8?B?R29KU0d6VGpuSGt3d1VwV013ZGlPaVR0Z0l3aVhUdVJzbDR5MEM1VTR2azhK?=
 =?utf-8?B?Q1VtWmNjVUU5RXErMDM2aHhneGNRUVk0bE43dlFnNWlPMWRVc1BKTTNFSG1C?=
 =?utf-8?B?OG9ZNmVqZnh5U3RXbU8yYU9raWRtVFNSaDdsd2E1eDNyQnRoMi9Wc2dlWmYy?=
 =?utf-8?B?T1JORkdJcHl1RTBUdG96R0VqZFJ5VVI1WjE2cXBXRW5iNE5yWmozVTFxV0RS?=
 =?utf-8?B?djJXTWEyanVVbS9DTUJXQ21MWmlrYVFSTzBWYnBmL0R3TGVxZVhXeEovbm1V?=
 =?utf-8?B?VkF0aDRPWGVmKzJ2a3lDam1iUFVQOVJqZjRsc3ZEUkk1c05sOHRlcEtwV1VT?=
 =?utf-8?B?RjI3TmpzUmtQZG1hV04rNWRCK2pHTE8rWjh2ZjI3dTdIR2lmRVkvd0Y1dCta?=
 =?utf-8?B?V2ZpQ1JQQmYxUWFITEk2SW5XZTh2R2xYWFFzandEcjByOW95bzJCWXBhZytO?=
 =?utf-8?B?YWMxdHJSaVlWdmV0RDB5c29kK0o3bS9xaEJ3TmJMQ3RrZEtwaWkxUGVPOGM3?=
 =?utf-8?B?dEJMSU5kd2VPdzVRMmhIUjdxdGxzbzkzeUM2UEsyaWhKdCtHVmphTGxxVkMx?=
 =?utf-8?B?dVdsV1R0bDc2VnB1L3JXSUl1TXpBbk1JQXVDVmNKVXN2NXV5enlNdVQ1RnR1?=
 =?utf-8?B?a0k1MG13SUVFNVY3WncrVmpkMUc2cTdETk1TdVJDZ2taampZWXB0Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54edd820-bb61-4ffa-ccb2-08df5acafeba
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:46:41.4188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kHGcxoye61acxa7LAsxXYUr3JOa9YeVB1J5qv4JkLkQIBkrxoS3zVpVkq4gO5QqILF72dvfrt40niXuEjxUSLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5846
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 16:46:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25415

On 14.12.26 15:12, Quirin Gylstorff wrote:
> This series changes two things in the CI test setup.
> 
> 1. zstd instead of xz for the deployed wic images (patches 1-2)
> 
> The wic images were compressed with xz -9 in deploy-cip-core.sh after
> the build, and every LAVA job decompresses the image again. The deploy
> step now compresses the wic image with zstd, and the wic-partitions
> archive, the reproducible build check and the LAVA templates use zstd as
> well. Decompression is about 4.5 times faster (qemu-arm: 2.2 to 2.8 s
> with xz, 0.5 s with zstd). The deploy script now also fails on missing
> artifacts instead of passing silently.
> The deployed artifacts change from *.wic.xz and *-wic-partitions.tar.xz
> to *.wic.zst and *-wic-partitions.tar.zst.
> 
> 2. A Python generator for the LAVA job definitions (patches 3-9)
> 
> submit_lava.sh built the LAVA jobs by editing templates with sed, grep
> and envsubst. The templates were not valid YAML, what job a chain of
> edits produces was hard to tell without running a test, and errors
> only showed up in LAVA. The new scripts/lava_jobs.py replaces the text
> editing with Jinja2 (python3-jinja2). It renders one template per kind
> of job (tests/templates/jobs), which includes the blocks of the LAVA
> actions (blocks/) and the shell commands of the negative tests
> (steps/). tests/templates/jobs.yml lists the tests, the targets and the
> values that differ per test and target. A variable without a value
> stops the generator with an error instead of leaving a placeholder in
> the job. The generator parses the rendered job with PyYAML before it
> writes it, and is covered by unit tests
> (python3 -m unittest discover -s tests/lava_generator), which now run in
> CI. The command line of submit_lava.sh is unchanged.
> tests/templates/README.md explains how a job is built, with examples
> for adding a test.
> 
> Jinja2 is used for the composition, because includes, conditions and
> parameters of a block replace the sed and grep line counting, and
> StrictUndefined catches missing values.
> 
> To publish and test the new image without replacing the shared image, the image tag is
> configurable (LAVACLI_IMAGE and LAVACLI_TAG, default
> $CI_REGISTRY_IMAGE/lavacli:latest).
> 
> Changes since v2:
> - Compress the wic image with zstd in deploy-cip-core.sh instead of
>   building a wic.zst with Isar. Drop kas/opt/deploy-zstd.yml and the
>   IMAGE_FSTYPES changes. Drop the image size comparison, it was measured
>   with the Isar-built wic.zst.
> - Make the lavacli image path configurable (LAVACLI_IMAGE) in addition
>   to the tag, so an image can be built, pushed and tested independently
>   of mainline.
> - Only a web pipeline with LAVACLI_CONTAINER set skips the builds and
>   tests. A scheduled pipeline with LAVACLI_CONTAINER builds the image and
>   runs the builds and tests as usual.
> 
> Changes since v1:
> - Drop the test-only patch that pointed CI at a branch image tag.
> - secure-boot-mismatch-keys works for every release again (trixie keys,
>   bookworm keys on trixie), as in the old script.
> - initramfs-crash only runs on qemu-amd64 and corrupts /dev/{{ disk }}5
>   instead of /dev/sda5. The file name of the kernel-panic job has the
>   target.
> - lava_jobs.py reads jobs.yml once, handles empty keys, rejects values
>   of the wrong type, exits with code 3 for a test that does not run on
>   the target, and is executable.
> - submit_lava.sh checks for python3-jinja2 and python3-yaml and says to
>   rebuild the lavacli image if they are missing.
> - repro-tests.sh writes the compression difference and Not-Reproducible
>   to diffoscope_output.txt and still compares the partitions after a
>   corrupt archive.
> - deploy-cip-core.sh fails if a no-kernel build has no tarball;
>   deploy-zstd.yml is not added twice and has its own header.
> - A web pipeline for the lavacli container on a branch other than the
>   default one with the tag latest now fails with a hint
>   (lavacli-container-refused).
> - Move "install packages non-interactively" before the generator.
> - Reword commit messages, shorten the Dockerfile subject, describe the
>   behaviour changes of the generator.
> - Restructure doc/README.lava-testing.md and tests/templates/README.md.
> 
> Testing:
> - Pipeline on an earlier version of this series (lavacli image under a
>   branch tag, before the review fixes and the added CI job): all builds
>   and all 38 LAVA test jobs passed.
>   https://gitlab.com/cip-project/cip-core/isar-cip-core/-/pipelines/3194767392
> - Unit tests pass at every patch from patch 7 on.
> Quirin Gylstorff (9):
>   scripts/deploy-cip-core: fail on missing artifacts
>   ci: deploy zstd compressed wic images
>   ci: make the lavacli image configurable
>   ci: allow building the lavacli container from a web pipeline
>   scripts/Dockerfile.lavacli: add Jinja2 and YAML
>   tests/templates: do not fail the test for an expected swupdate failure
>   scripts: add a Python LAVA job generator with Jinja2 templates
>   scripts/submit_lava: generate the LAVA jobs with lava_jobs.py
>   doc: describe the LAVA job generator
> 
>  .gitlab-ci.yml                                |  63 ++-
>  .reproducible-check-ci.yml                    |  14 +-
>  doc/README.lava-testing.md                    |  90 +++-
>  scripts/Dockerfile.lavacli                    |   2 +-
>  scripts/deploy-cip-core.sh                    |  52 ++-
>  scripts/lava_jobs.py                          | 395 ++++++++++++++++++
>  scripts/submit_lava.sh                        | 227 +---------
>  tests/lava_generator/lava_test_helpers.py     |  37 ++
>  .../lava_generator/test_lava_branch_names.py  |  64 +++
>  tests/lava_generator/test_lava_cli.py         | 210 ++++++++++
>  tests/lava_generator/test_lava_core.py        | 284 +++++++++++++
>  tests/lava_generator/test_lava_fragments.py   | 126 ++++++
>  tests/lava_generator/test_lava_mcom_jobs.py   | 123 ++++++
>  tests/lava_generator/test_lava_qemu_jobs.py   | 240 +++++++++++
>  tests/lava_generator/test_lava_quoting.py     | 103 +++++
>  tests/templates/IEC_template.yml              |  79 ----
>  tests/templates/M-COM-x86.yml                 |  54 ---
>  tests/templates/README.md                     | 293 +++++++++++++
>  tests/templates/blocks/boot/login.yml.j2      |  18 +
>  tests/templates/blocks/boot/mcom.yml.j2       |  32 ++
>  tests/templates/blocks/boot/qemu.yml.j2       |  22 +
>  .../blocks/boot/qemu_noprompt.yml.j2          |  15 +
>  .../blocks/command/restart_tpm.yml.j2         |  21 +
>  .../templates/blocks/command/start_tpm.yml.j2 |  14 +
>  .../deploy/downloads_postprocess.yml.j2       |  25 ++
>  .../blocks/deploy/firmware_image.yml.j2       |  14 +
>  tests/templates/blocks/deploy/mcom.yml.j2     |  17 +
>  tests/templates/blocks/deploy/mcom_swu.yml.j2 |  18 +
>  tests/templates/blocks/deploy/swu.yml.j2      |  16 +
>  tests/templates/blocks/deploy/tmpfs.yml.j2    |  30 ++
>  tests/templates/blocks/header/mcom.yml.j2     |  29 ++
>  tests/templates/blocks/header/qemu.yml.j2     |  35 ++
>  tests/templates/blocks/test/iec.yml.j2        |  19 +
>  tests/templates/blocks/test/monitor.yml.j2    |  17 +
>  .../blocks/test/swupdate_apply.yml.j2         |  26 ++
>  .../blocks/test/swupdate_check_ustate.yml.j2  |  26 ++
>  .../blocks/test/swupdate_inline.yml.j2        |  30 ++
>  .../test/swupdate_mcom.yml.j2}                |   8 +-
>  tests/templates/jobs.yml                      | 202 +++++++++
>  tests/templates/jobs/iec.yml.j2               |  22 +
>  tests/templates/jobs/secure_boot.yml.j2       |  25 ++
>  .../jobs/secure_boot_negative.yml.j2          |  22 +
>  tests/templates/jobs/swupdate.yml.j2          |  50 +++
>  tests/templates/jobs/swupdate_negative.yml.j2 |  19 +
>  .../secureboot_corrupt_rootfs_steps.yml       |  10 -
>  tests/templates/secureboot_negative_test.yml  |  84 ----
>  tests/templates/secureboot_template.yml       |  70 ----
>  .../secureboot_unsigned_bootloader_steps.yml  |  10 -
>  .../secureboot_unsigned_kernel_steps.yml      |  10 -
>  .../templates/steps/corrupt_partition.yml.j2  |  11 +
>  tests/templates/steps/corrupt_rootfs.yml.j2   |  16 +
>  tests/templates/steps/corrupt_swu.yml.j2      |  15 +
>  .../steps/corrupt_swu_artifact.yml.j2         |  18 +
>  tests/templates/steps/no_postprocess.yml.j2   |  10 +
>  tests/templates/steps/same_uuid.yml.j2        |  18 +
>  .../steps/unsigned_bootloader.yml.j2          |  16 +
>  tests/templates/steps/unsigned_kernel.yml.j2  |  16 +
>  .../swupdate_corrupt_swu_artifact_steps.yml   |  12 -
>  .../templates/swupdate_corrupt_swu_steps.yml  |   9 -
>  tests/templates/swupdate_negative_test.yml    |  94 -----
>  .../swupdate_reboot_without_confirm.yml       |  48 ---
>  tests/templates/swupdate_same_uuid_steps.yml  |  12 -
>  tests/templates/swupdate_template.yml         | 135 ------
>  63 files changed, 2965 insertions(+), 877 deletions(-)
>  create mode 100755 scripts/lava_jobs.py
>  create mode 100644 tests/lava_generator/lava_test_helpers.py
>  create mode 100644 tests/lava_generator/test_lava_branch_names.py
>  create mode 100644 tests/lava_generator/test_lava_cli.py
>  create mode 100644 tests/lava_generator/test_lava_core.py
>  create mode 100644 tests/lava_generator/test_lava_fragments.py
>  create mode 100644 tests/lava_generator/test_lava_mcom_jobs.py
>  create mode 100644 tests/lava_generator/test_lava_qemu_jobs.py
>  create mode 100644 tests/lava_generator/test_lava_quoting.py
>  delete mode 100644 tests/templates/IEC_template.yml
>  delete mode 100644 tests/templates/M-COM-x86.yml
>  create mode 100644 tests/templates/README.md
>  create mode 100644 tests/templates/blocks/boot/login.yml.j2
>  create mode 100644 tests/templates/blocks/boot/mcom.yml.j2
>  create mode 100644 tests/templates/blocks/boot/qemu.yml.j2
>  create mode 100644 tests/templates/blocks/boot/qemu_noprompt.yml.j2
>  create mode 100644 tests/templates/blocks/command/restart_tpm.yml.j2
>  create mode 100644 tests/templates/blocks/command/start_tpm.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/downloads_postprocess.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/firmware_image.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/mcom.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/mcom_swu.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/swu.yml.j2
>  create mode 100644 tests/templates/blocks/deploy/tmpfs.yml.j2
>  create mode 100644 tests/templates/blocks/header/mcom.yml.j2
>  create mode 100644 tests/templates/blocks/header/qemu.yml.j2
>  create mode 100644 tests/templates/blocks/test/iec.yml.j2
>  create mode 100644 tests/templates/blocks/test/monitor.yml.j2
>  create mode 100644 tests/templates/blocks/test/swupdate_apply.yml.j2
>  create mode 100644 tests/templates/blocks/test/swupdate_check_ustate.yml.j2
>  create mode 100644 tests/templates/blocks/test/swupdate_inline.yml.j2
>  rename tests/templates/{swupdate-test-action-M-COM.yml => blocks/test/swupdate_mcom.yml.j2} (80%)
>  create mode 100644 tests/templates/jobs.yml
>  create mode 100644 tests/templates/jobs/iec.yml.j2
>  create mode 100644 tests/templates/jobs/secure_boot.yml.j2
>  create mode 100644 tests/templates/jobs/secure_boot_negative.yml.j2
>  create mode 100644 tests/templates/jobs/swupdate.yml.j2
>  create mode 100644 tests/templates/jobs/swupdate_negative.yml.j2
>  delete mode 100644 tests/templates/secureboot_corrupt_rootfs_steps.yml
>  delete mode 100644 tests/templates/secureboot_negative_test.yml
>  delete mode 100644 tests/templates/secureboot_template.yml
>  delete mode 100644 tests/templates/secureboot_unsigned_bootloader_steps.yml
>  delete mode 100644 tests/templates/secureboot_unsigned_kernel_steps.yml
>  create mode 100644 tests/templates/steps/corrupt_partition.yml.j2
>  create mode 100644 tests/templates/steps/corrupt_rootfs.yml.j2
>  create mode 100644 tests/templates/steps/corrupt_swu.yml.j2
>  create mode 100644 tests/templates/steps/corrupt_swu_artifact.yml.j2
>  create mode 100644 tests/templates/steps/no_postprocess.yml.j2
>  create mode 100644 tests/templates/steps/same_uuid.yml.j2
>  create mode 100644 tests/templates/steps/unsigned_bootloader.yml.j2
>  create mode 100644 tests/templates/steps/unsigned_kernel.yml.j2
>  delete mode 100644 tests/templates/swupdate_corrupt_swu_artifact_steps.yml
>  delete mode 100644 tests/templates/swupdate_corrupt_swu_steps.yml
>  delete mode 100644 tests/templates/swupdate_negative_test.yml
>  delete mode 100644 tests/templates/swupdate_reboot_without_confirm.yml
>  delete mode 100644 tests/templates/swupdate_same_uuid_steps.yml
>  delete mode 100644 tests/templates/swupdate_template.yml
> 

To move forward, a bit, I've already merged patches 1-3 and 6.

Thanks,
Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
