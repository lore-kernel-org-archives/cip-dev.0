Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23056.1796916151998701196
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 07:22:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=HgUGzgcU;
 spf=pass (domain: siemens.com, ip: 40.107.162.16, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ei6hvtX4qJLQdDG/z/z8YCXQ/euXn1I1dmPo0JRF0cb5SDa5t9l1GKS62yyUoEYwgYlVvBDQwSl2K+1pyqFalug7mBpZJpW9BZJHDvn5lumXbt/E16Yue+ye1l/K/KCu39387Gi60RhjechIsWTegRAUxzkEZ7kFs9PjEVNDlbjaP9na7/cWsVwTi0KdeSpMcSRtj0nrIgkcR0bQEvZdyV7wDFsPznvWFQrShOumulDMbv2wPe/JyiIevSXeOgd6oliCMaYBJgNNOpV4JxrhZWiv/gFMNeqIYhjchP7p/GkfbQ6zmT5qzZ1w07bSToHmcamJ4UyklQEYH01QfanxQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ILTH0MxnHPgF853n5bW6bVe5+hHkCFHiXiH3VsoWnX8=;
 b=yHkmTdABe+g2qOla9W4/yOxBha1sRFEGVwonMYlawEM9cKKhAuCm1ZMm5Nwk5EuYKG1Gjf5goDHzR5jfr5J11xjQUUqKHxNhS5tHvtlDORQjwFhRfpZ1ETY216zFRMOdwKOhVt5i0UCMnDaLr9TVo7O2QZCzoO5Owk/Dg6+6G2icPTH/vMV+ZZ6xXsz1dSRcX+E8ePOHgr8CynaVJ3Gtx1cWVQE7v+oB6AncXpQMTVXyOchSaaond9JQrNVxOLp01lE3UaHn7StLrIBkjW3u+FARYzqOIBiArcTvabcRBDT8q7zy5OGhxNUGtRMfoR6EBFY0uIWQfUEHBvWyiNzMHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ILTH0MxnHPgF853n5bW6bVe5+hHkCFHiXiH3VsoWnX8=;
 b=HgUGzgcUUhKOVqDOg/2jiraqMycAX6ynLiUGCBboRnRudirmCahWKs9E49ppIGUjl/AITTEyEl8qTrZOs5joMFj/4CPk/7eGDfKfTDziPgsZq1tlrp8sA2drzyRrXVUDZGHLj6LBNREA6ric0ciSxoelpzIYZ9otYFD58izpRz2bv9u9g1Q6XdB+n1UlRFc3v75Y1xLPXTB+NTfnS/6/wS/hLq8lO1Ebxvr8+ZL/LOu8oHFLOh89kQ59SsYIZKkfXol64V2DtAAOq+JUntzzSlHCE/mGK1X0ZqbMt8sA0F2htuYs/mDKrx55YWAwyyoGwy0g8CF3K6Z8J43AX4VXCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAWPR10MB7700.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 15:22:26 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:22:26 +0000
Message-ID: <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
Date: Thu, 10 Dec 2026 16:22:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd
 compressed wic images
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-2-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-2-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:610:76::26) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAWPR10MB7700:EE_
X-MS-PublicTrafficType: Email
client-request-id: d0e55f8d-5ebf-4944-a689-857d2a71fb13
request-id: 7d102faa-23ef-46ec-4aad-08df56d1657a
X-MS-Office365-Filtering-Correlation-Id: 7d102faa-23ef-46ec-4aad-08df56d1657a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|261009223027099003|6133799003|3023799007|20052099010|55112099003|22082099003|18002099003|261022075727099003|10067099003|261022115727099003|261102123227099003|261026121527099003|261026130827099003|261021130227099003|261021123027099003|261021133027099003|261022105027099003|261021121427099003|261021135927099003|261028144727099003|261026140227099003|261022113327099003|261026135527099003;
X-Microsoft-Antispam-Message-Info: NUecrHUGSZ13alnOXDmn47Nmf4QPmeQr93Zs3Vz5/0F0dukDf/9W0sUlHPv6IXekU5Y37IO6BWIiSA3GNAUzrAQvv6gMBUqKxZ0m6Bb156N0GXEjTCxBgy6LmaE+15W4Ja4yVSSw8QVcxLcmwCAAJHLiOpqFu4pF0P+YX1Thd/Qgpbg2V5OqDthB2tgFJmNOGMLPTHisO7IcDk/PIDxQ8Lzt2/Q6yUk8mvOJ53XpaF9sW1BHk1NcW95Sd6RZv3pku6dCBhwHJR12BWj382OJaHKVsr0JMFRxXYcs3fUdqIDdZFVt6SHvSB1r+PoDRBPZyKuLenj8Yj5em/1SHxToXFwAYTDJTNfeTZoW9eK/iTP8+3cFT9tjTp3RKYLy9SnDUMFCx5gTZk6UQhyC7UAe4qbpEgIEnvxsFzSlgOnGzNk6XeKL6hgcy9xlFDBRhu3p9zMEza93dlgyjE0foCfeiDlFrjwecVc3XwjVQtLMhl63inOktDgKpLbgrrJsRzIftqJfKLoA8VyxW3dPYbyyodD53Z7/t9cZV6Mysbd00dv29eDXsj4tLAbz/nTU7qOVlXXjrNhq4WuULZRUkeYhowWdn+0OYc/4Op898nPvlEBaWWxrqtIir7nYpSYrxiZiQpn9O9TzShsznImn1gm20kKIPpF3yLJ1ooYJNU9IRpw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(20052099010)(55112099003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261022115727099003)(261102123227099003)(261026121527099003)(261026130827099003)(261021130227099003)(261021123027099003)(261021133027099003)(261022105027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026140227099003)(261022113327099003)(261026135527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dFEwd1o4dVRHWURPb3UzVFBkY1R6SkVPRXpEN3VhbW80ek1WdDRNcUhYS2M3?=
 =?utf-8?B?Q09WbXRoQUR6eE8rV2pZR3FPa2pVSWVSMWJEcCtaNjdOcXo1MDF0c1BOcmFY?=
 =?utf-8?B?MDArVTg4T2VjS2xob1hCcVcvdHFDNlZCRXZJVHNPNUc1elF5NWx5UWtXNWhy?=
 =?utf-8?B?QVAxc0hZc2NuNEV6aEJwQXM2NEVkUlk4WkVpTy9zRmZxbytBZys0b2FKc21x?=
 =?utf-8?B?Uk4rVGxVS0lrL0MycmNtNnlBbTd2aWFBVHlzV2NXVDRvWVQ2UzJzOE9NeUpl?=
 =?utf-8?B?a0dNdWdJT2hWbklKTXk5OUlXSjRabTU3TDBaV21jRVE3UGVVVy9nMGhSZ1pm?=
 =?utf-8?B?MW5YeTZOSktQRnVNZXh4OUd6Q1p2cXIwaXZPamk4SW5NMjVxTWRQbElYNWNj?=
 =?utf-8?B?cVVhKzYwblJsbStqSUxUL3BHdjBKYUp6K1FEZHYvdy9INWVkamdqT1ZNaEd6?=
 =?utf-8?B?cFFOR241aE5hVWpiL201TFB5b0g1WVYxN0NXSnNZNmx1Z0Z3dmw2VGNFR3ZJ?=
 =?utf-8?B?WWRGbFNWdjhoNExKT1c5Ukg0TjkvVHlmZ0gyejVNZ0NNb1czWlBiU3VuU2Ny?=
 =?utf-8?B?M29tMEJlT1MvcnZKbTJmS0VoYytTWlpNYlN5SHpBZ0R4VzVGQmdaMUMxdGd2?=
 =?utf-8?B?S2RrdnJxVXZQNnB2M3NkSDJQNHFETDFmL01KSE9HQml1Q1llajBIREQ5ZTIy?=
 =?utf-8?B?V2pBSHhqUHlrRDRQNjZFOXFueWVvU1NJcXhkTTY2eE5rZndVeUdZb0o1dkNN?=
 =?utf-8?B?VWc4RDJoc1lLRlhlWDdkbnc5TEFxeVAyQ3d4dVZFei9BT0pEeEhuc1RXQXAy?=
 =?utf-8?B?RFFSbzVNNGhoYmJjN2I1SFR6L0Q4b3dERmZGUnppc3NIU214aHRzZ0czQ2tz?=
 =?utf-8?B?VE1nNmpzUWNIM0JjSXkwdnU0N210eEN1RHVjSm1tYm96bmRKbzEzTTlGSHFM?=
 =?utf-8?B?UkloemFRSW5uazhGV1BSRjBzQ3AxYmxTOEZUSEhqYkZ4VEdpVzQ1aTRCMEVF?=
 =?utf-8?B?ckVvZHZtQmZ3NzR5MHNCSFh4OVFGWEJDM1A5ekt6UUlFMWFhRWVaVjVUanMy?=
 =?utf-8?B?V1FFS3hxYk4zNFNSZmgvanlPejlwWVVPb0R2WXBLc0UwZ3E2UVFyQ3drQW9O?=
 =?utf-8?B?UjdkNUZKRGN3NWJEVjgwSExWSTE4a3BXTUc3UFVRY1VnYUMyOFN3MTR4d1ZZ?=
 =?utf-8?B?VjhjZytYbmlRc1F1UDRPUTBWamFycStaUlZlb0ZIMDc1T2swZm9HeHNteWNK?=
 =?utf-8?B?S2NLVnRsQnVIOFAzV3A2VUcxNUlSdnR4Yy83RlhDMmJEakRuSWszVCsrV2cy?=
 =?utf-8?B?RldCa1RFTnpPL1RLOWF5MlQ5SGh0TnJwbCt6ZkpnVlNxK3Y5aVhxZWQxY28w?=
 =?utf-8?B?VWZiUjQ3WnNpc2pUdWs0ZHIxRjlwaW12QmZiQThMMWduMS9MMDdGcGJkWGNY?=
 =?utf-8?B?dVFFZWNVc0t3bFRWMkEvejE3cXhoN1dwZUtnUCtNeTN3WklyWUZDZmRKSWNM?=
 =?utf-8?B?RWZRK25tdElRWWdsdGx2cWpneldyTlpxNFltYWdFbDR0bGJKbjdmbkZEdWdt?=
 =?utf-8?B?QUNHcjg5dHpZeitERGpwS04vcG5taW45THRYUjIzUlNBN1hHOFJ4dSt4UW04?=
 =?utf-8?B?NzYvK2lkNERGSEVCSGZOOFltcUp0YWZjMThQMmw2WDNtaWFzZGx0QXZlUnVu?=
 =?utf-8?B?V0tYQnJrVmt2YjJDdG5XY0ZxMVE4VndtY3IxT0dpVWF6TEFBK1NjT1VYU2hD?=
 =?utf-8?B?Q3R4dWhVcnRva2ptUTJVSUwvZXE2RG1FSUZoM1JMK0UrQWRmcmVVZzVUVEtI?=
 =?utf-8?B?MEVINU5QeXVpUXdsbXpVZ01jNE5vVGh3a2tqUGM2ZWVSdmNGZ1Z5UWtNTFV0?=
 =?utf-8?B?K0FCVVFqczRNN3pWV0o1TzVLN3FRYzV5K05OaXdCV3F0VlY2d3dRcGJWbGFM?=
 =?utf-8?B?Zmk3dlBqakJYWDkvM1lTTXVjb2FxMzRUYkRmMlg4YmpvZFRhS2VFSGk3dmdJ?=
 =?utf-8?B?a1luYWZnNVJ3RzNla20xbk5mK3VWaWhlRi93WFFBdWtuNElJV3hIQXVVbVpV?=
 =?utf-8?B?WHBoSURSUzNTd2RneGV1RlM4eXcwWkliQU9oUHVCc3ovS3hpMFhlZ0dYdVZP?=
 =?utf-8?B?dE9hVzhMZlhQSndLYUdLZCtyS1lzeEZodWNTdVRDL0Q2YkZnVGZOTStxVXQz?=
 =?utf-8?B?NGlWb2RjaS91RDVGRjZqUzhIcWNyNkNiVTRGVTVNRHg5d25wcHZPNUpVeDlC?=
 =?utf-8?B?VUQ2UDFwUVBrY1VpSWE0ZWN0aUtjNk9xZWs1SjFET2xBRmVZSWo4ZG1yL1VW?=
 =?utf-8?B?TFJBR1VZRXVGenYzazdCMFBPN09mYlFlaCtZOFF6RVhCNzVPd00yQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d102faa-23ef-46ec-4aad-08df56d1657a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:22:26.1598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rQHy5ujv82ZGTwB8sog5LerM5F77S+vxlrPFKRrOnXnAgxvic5NaPY2RU1oSE3KC6XvOZNJNT17mtgEQTLIeAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7700
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 15:22:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25324

On 01.12.26 15:15, Quirin Gylstorff wrote:
> deploy-cip-core.sh compressed the wic images with xz -9 after the build,
> and every LAVA test run decompressed the image again, which is slow.
> 
> In CI builds that deploy a wic image, Isar now also produces a .wic.zst
> through the new kas/opt/deploy-zstd.yml, and the deploy step uploads it
> without compressing again. Local builds are unchanged. Decompression is
> about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
> zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
> +0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the LAVA
> templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
> compression from the file extension, as it did for xz.
> 
> The reproducible build check downloads the deployed files, so it has to
> change in the same commit. It compares the .wic.zst files directly and
> decompresses them only if they differ. A difference in the compression
> alone is not reported as not reproducible, but noted in
> diffoscope_output.txt. A corrupt archive is reported there as well, and
> the partitions are still compared.
> 
> The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
> and *.tar.zst.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml                               |  3 ++
>  .reproducible-check-ci.yml                   | 14 +++---
>  kas/opt/deploy-zstd.yml                      | 19 ++++++++

Please no extra option. Just switch to zst and be done. It looks like no
one needs xz anymore.

>  scripts/deploy-cip-core.sh                   |  9 ++--
>  scripts/repro-tests.sh                       | 49 ++++++++++++++------
>  scripts/submit_lava.sh                       |  2 +-
>  tests/templates/IEC_template.yml             |  4 +-
>  tests/templates/M-COM-x86.yml                |  2 +-
>  tests/templates/secureboot_negative_test.yml |  4 +-
>  tests/templates/secureboot_template.yml      |  4 +-
>  tests/templates/swupdate_negative_test.yml   |  4 +-
>  tests/templates/swupdate_template.yml        |  4 +-
>  12 files changed, 81 insertions(+), 37 deletions(-)
>  create mode 100644 kas/opt/deploy-zstd.yml
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index bf21e744..bb75e27a 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -72,6 +72,9 @@ default:
>      - if [ "${security_test}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/security_test.yml"; fi
>      - if [ "${swupdate_version}" = "2022.12" ]; then base_yaml="${base_yaml}:kas/opt/swupdate-2022.12.yaml"; fi
>      - if [ "${no_kernel}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/no_kernel.yml:kas/opt/targz.yml"; fi
> +    - case ":${base_yaml}:" in *:kas/opt/deploy-zstd.yml:*) ;; *)
> +        if [ "${deploy}" = "enable" ] && [ "${no_kernel}" != "enable" ]; then base_yaml="${base_yaml}:kas/opt/deploy-zstd.yml"; fi;;
> +      esac
>      - echo "Building ${base_yaml}"
>      - kas build ${base_yaml}
>      - if [ "${deploy}" = "enable" ]; then scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} wic; fi
> diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
> index f8a79527..29e771ca 100644
> --- a/.reproducible-check-ci.yml
> +++ b/.reproducible-check-ci.yml
> @@ -15,7 +15,7 @@
>  .repro-build:
>    variables:
>      use_rt: disable
> -    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml"
> +    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml:kas/opt/deploy-zstd.yml"
>      release: trixie
>      # This target include base + swupdate + secureboot + security
>      extension: security
> @@ -64,7 +64,7 @@
>      extension: security
>      image_base: "cip-core-image-cip-core"
>    before_script:
> -    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget
> +    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget zstd
>    script:
>      - if [ "${extension}" = "security" ]; then
>          image_base="cip-core-image-security-cip-core";
> @@ -76,12 +76,12 @@
>          local base_url="${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/${target}/rb/build${build_num}";
>  
>          mkdir -p "$dir";
> -        wget "${base_url}/${image_base}-${release}-${target}.wic.xz";
> -        xz -d ${image_base}-${release}-${target}.wic.xz && mv ${image_base}-${release}-${target}.wic "$dir";
> +        wget "${base_url}/${image_base}-${release}-${target}.wic.zst";
> +        mv ${image_base}-${release}-${target}.wic.zst "$dir";
>  
> -        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.xz";
> -        tar -xJf ${image_base}-${release}-${target}-wic-partitions.tar.xz -C "$dir";
> -        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.xz;
> +        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.zst";
> +        tar -xf ${image_base}-${release}-${target}-wic-partitions.tar.zst -C "$dir";
> +        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.zst;
>  
>          if [ "${extension}" != "none" ]; then
>            wget "${base_url}/${image_base}-${release}-${target}.swu" && mv ${image_base}-${release}-${target}.swu "$dir";
> diff --git a/kas/opt/deploy-zstd.yml b/kas/opt/deploy-zstd.yml
> new file mode 100644
> index 00000000..c3fe66cc
> --- /dev/null
> +++ b/kas/opt/deploy-zstd.yml
> @@ -0,0 +1,19 @@
> +#
> +# CIP Core, zstd compressed wic image for deployment
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# Authors:
> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +# Additionally create a zstd compressed wic image (.wic.zst) for deployment
> +# by the CI (scripts/deploy-cip-core.sh). Not needed for local builds.
> +
> +header:
> +  version: 23
> +
> +local_conf_header:
> +  deploy-zstd: |
> +    IMAGE_FSTYPES:append = " wic.zst"
> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
> index fe3ffb77..dc3a222b 100755
> --- a/scripts/deploy-cip-core.sh
> +++ b/scripts/deploy-cip-core.sh
> @@ -58,13 +58,12 @@ if [ -f "${BASE_PATH}.wic" ]; then
>  	elif [ "$DEPLOY" = "wic-partitions" ]; then
>  		# deploy individual wic partitions, helpful for RB tests
>  		cd build/tmp/deploy/images/"$TARGET"
> -		tar --ignore-failed-read -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "${BASE_FILENAME}".wic.p*
> -		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.xz" "${S3_TARGET}"
> +		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
> +		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
>  		cd -
>  	else
> -		echo "Compressing $BASE_FILENAME.wic..."
> -		xz -9 -k -T0 "${BASE_PATH}.wic"
> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TARGET}"
> +		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
> +		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>  		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>  
>  		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
> diff --git a/scripts/repro-tests.sh b/scripts/repro-tests.sh
> index 4f30c414..cde03c35 100755
> --- a/scripts/repro-tests.sh
> +++ b/scripts/repro-tests.sh
> @@ -112,20 +112,43 @@ if [ -f "${artifacts1}/${swu_file}" ] && [ -f "${artifacts2}/${swu_file}" ]; the
>  fi
>  
>  # compare wic files
> +# The images are deployed zstd compressed. Compare the compressed files
> +# first and only decompress if they differ, so that a difference in the
> +# compression alone is not reported as not reproducible.
>  res_wic=0
> -image1_sha256sum=$(sha256sum "${artifacts1}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
> -image2_sha256sum=$(sha256sum "${artifacts2}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
> -if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${RED}Not-Reproducible${NC}"
> +wic_file="${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.zst"
> +if [ ! -f "${artifacts1}/${wic_file}" ] || [ ! -f "${artifacts2}/${wic_file}" ]; then
> +	echo "${wic_file}: ${RED}missing${NC}" | tee -a diffoscope_output.txt
>  	res_wic=1
> -	echo "Running diffoscope on individual partitions..."
> -	for part_num in $(seq 0 7); do
> -		part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
> -		if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
> -			run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
> -		fi
> -	done
>  else
> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
> +	image1_sha256sum=$(sha256sum "${artifacts1}/${wic_file}" | awk '{ print $1 }')
> +	image2_sha256sum=$(sha256sum "${artifacts2}/${wic_file}" | awk '{ print $1 }')
> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
> +		# set -e does not cover pipelines, test the archives first
> +		if ! zstd -tq "${artifacts1}/${wic_file}" "${artifacts2}/${wic_file}"; then
> +			# compare the partitions below, they are deployed separately
> +			echo "${wic_file}: ${RED}corrupt archive${NC}" | tee -a diffoscope_output.txt
> +		else
> +			image1_sha256sum=$(zstd -dc "${artifacts1}/${wic_file}" | sha256sum | awk '{ print $1 }')
> +			image2_sha256sum=$(zstd -dc "${artifacts2}/${wic_file}" | sha256sum | awk '{ print $1 }')
> +			if [ "$image1_sha256sum" = "$image2_sha256sum" ]; then
> +				echo "${wic_file}: compressed files differ, content is identical" | \
> +					tee -a diffoscope_output.txt
> +			fi
> +		fi
> +	fi
> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
> +		echo "${wic_file}: ${RED}Not-Reproducible${NC}" | tee -a diffoscope_output.txt
> +		res_wic=1
> +		echo "Running diffoscope on individual partitions..."
> +		for part_num in $(seq 0 7); do
> +			part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
> +			if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
> +				run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
> +			fi
> +		done
> +	else
> +		echo "${wic_file}: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
> +	fi

The changes beyond s/xz/zstd/ are unexpected here and not explained. Can
you elaborate?

>  fi
> -exit $(( res_swu || res_wic ))
> \ No newline at end of file
> +exit $(( res_swu || res_wic ))
> diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
> index 11f3a5c7..d36aed2e 100755
> --- a/scripts/submit_lava.sh
> +++ b/scripts/submit_lava.sh
> @@ -213,7 +213,7 @@ create_job_mcom () {
>  	else
>  		# swupdate -d option does not work on M-COM, so .swu file is deployed to downloads
>  		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_deploy_download.yml"
> -		sed -i -e "s@flasher@downloads@g" -e "s@wic.xz@swu@g" "${job_dir}/swupdate_deploy_download.yml"
> +		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupdate_deploy_download.yml"
>  		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_dir}/${1}_${2}.yml"
>  
>  		# Remove the deploy to download yml file once it is placed in the job definition
> diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_template.yml
> index dd02bb75..bf7279e1 100644
> --- a/tests/templates/IEC_template.yml
> +++ b/tests/templates/IEC_template.yml
> @@ -40,8 +40,8 @@ actions:
>          image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>                      -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>                      -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
> -        compression: xz
> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
> +        compression: zstd
>  
>        #Firmware#
>          #Firmware_args#
> diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
> index 107243d0..01adee94 100644
> --- a/tests/templates/M-COM-x86.yml
> +++ b/tests/templates/M-COM-x86.yml
> @@ -31,7 +31,7 @@ actions:
>      to: flasher
>      images:
>        image:
> -        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.xz
> +        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.zst
>  
>  # BOOT BLOCK
>  - boot:
> diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates/secureboot_negative_test.yml
> index a8e42268..0814b868 100644
> --- a/tests/templates/secureboot_negative_test.yml
> +++ b/tests/templates/secureboot_negative_test.yml
> @@ -37,8 +37,8 @@ actions:
>        minutes: 30
>      images:
>        system:
> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
> -        compression: xz
> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
> +        compression: zstd
>      postprocess:
>        docker:
>          image: debian:bookworm
> diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secureboot_template.yml
> index 723adb34..2a150b8f 100644
> --- a/tests/templates/secureboot_template.yml
> +++ b/tests/templates/secureboot_template.yml
> @@ -40,8 +40,8 @@ actions:
>          image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>                      -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>                      -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
> -        compression: xz
> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
> +        compression: zstd
>  
>        #Firmware#
>          #Firmware_args#
> diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/swupdate_negative_test.yml
> index 70d4d770..950368f1 100644
> --- a/tests/templates/swupdate_negative_test.yml
> +++ b/tests/templates/swupdate_negative_test.yml
> @@ -48,8 +48,8 @@ actions:
>          image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>                      -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>                      -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
> -        compression: xz
> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
> +        compression: zstd
>  
>        #Firmware#
>          #Firmware_args#
> diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupdate_template.yml
> index 63b3b10c..cd1c98cb 100644
> --- a/tests/templates/swupdate_template.yml
> +++ b/tests/templates/swupdate_template.yml
> @@ -40,8 +40,8 @@ actions:
>          image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>                      -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>                      -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
> -        compression: xz
> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
> +        compression: zstd
>  
>        #Firmware#
>          #Firmware_args#

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
