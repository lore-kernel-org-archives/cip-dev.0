Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23080.1796916223803899182
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 07:23:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=DRmvE+Dx;
 spf=pass (domain: siemens.com, ip: 52.101.65.6, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yk5MOBE9TlnjbV6DQLYWKGJk9PtwIxRiwmrnaVgOlHpSxYfehQwcFoCzwZen3i2BidF+TYgTwuU/knBNhOVOcZnmlZlSCR0jDP9LMwF9+OGyumrshr3OpC/GKm14ajrSXIBEWZjMSYsklOs4f5PmguT5/y7MwmLsby9V6rvMI6FpNvcLVGECFCmwGnjK+cloYFt7OOEA6vqmk3eCk1nZVYfZ/ag3RusC3syvZlT8mW9SkzgV/XyTGjFHl0eGELcft5++VNNibj83g7a9nnjmnLpw84B92IJVKMhcL0Tl7lH63THBQcnpL36jP4tUiwtAD4Fa9Pe0MqpAKQvxuKvWCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JMs7nY2MeTn7YK7EmBDGmlrE0YRKA+ym2MmW0s5aa8w=;
 b=FmeVRSHTpsP3uIT82FRG9JgYJJ4nKRLdD7EZet7E8rw/E3W9ddV9gQYrQ1zcEpX8gpdbVnUKZfnPWiX+ktsnJDk+OLLD0B1TgGIjRX1s5l3/Bq5TdZEnBhvZh5nOmfFm/b8PB1ROAlJe6RpGethYv6kzjUo2b7B+27SKcgMFE1UvSep3+biJVdaZH9iRsw13gDG+6gNj05uxis6TYWl03Uy8+cZlO+BxsjMwm0pj3i3iTNKYv9JBZREvMfdLVWvZnedB0cnInaikHsIab1rG6B5i290EyeoRnECFQwJHgiNcgXM/mIIGVTB14c7QOvsQJ8S8em5CVxohBY99NbT8kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JMs7nY2MeTn7YK7EmBDGmlrE0YRKA+ym2MmW0s5aa8w=;
 b=DRmvE+Dx/1duG6ieAw5YCks+VfTywMFhjpoN/K0+GemK1IqjL2DOhYVohXpTZ921FyJGLAumNbnn2NG49CtLI02Mog06f4BG8qDAOZQ4L0H1dD3DWwkh+/xGf3iII6KeUyDC+hFJfbetva0eIgGl/TuczhkFrbcwkeW8YbahF993J5YQZKxcGpd72uUHlDXE9buaY0YtS7J3Q7bnfBWtug1kcHi8TTjHrLniy58T8L6WKc6SrS+8J6UQDedSWHAiXl0nYuIEqbJSvOFncIgYDADwkNZ1vW7tQEDyfz66U3t3Zwau0khv79jMcr3PTIa9S6fE4v8ESIxWyGZFvUBDDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB7229.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 15:23:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:23:39 +0000
Message-ID: <e4937af2-6b1b-433c-bcdb-087086d28dfa@siemens.com>
Date: Thu, 10 Dec 2026 16:23:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 02/10] scripts/deploy-cip-core:
 fail on missing artifacts
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-3-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-3-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:610:76::26) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB7229:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5c8b27dd-0013-4bc9-b13e-13cc20298b8b
request-id: 76041cfb-0667-4fde-2c2c-08df56d19119
X-MS-Office365-Filtering-Correlation-Id: 76041cfb-0667-4fde-2c2c-08df56d19119
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|261022115727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|10067099003|261028144727099003|261009223027099003|56012099006|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: emYl+AMP3cZ1WnTLJOgTQy8xHpz/iFnXYcps4pYU6VJHV+qFLMDgdH/VvcUMJT31riiXaQXmu1OuGP7bQz86hhpxUPd86axBOBT2yV2YMn1FVSCTzbGm6VEk9TmAsjGznk30/iKe8h+UIksTt9tSBO47nDgNuQPoQ4JxyjDS0wog6Gfo6LDcoEUQuWovJkd+7G43IdOE1NlTwRknPQTgf9vyhIrt+Zsij8vGFyk//rPEvOc13We5bI8WImeifxZE8LtPJlUS4ltV3TlcMaSW33daPAbYzESTUKIkY5FOYjD8Iff1TiB3jC1VbEeRI64npq7SNwg2TNoxRdhVagYWDo5i3cCrasveQCxY8izJdpCvLQJi2H7hJFMq80hvlqeNmsXKnw89ncU0jy3q5JUztvZh48C1W9pANOvtAdRfk5G97ds2AxmNgbjIH2Hs7ulOpA/Wo0moBlniw05+8GnQ055hSDYWR0n3VwxWjXrsQ6yMpDwdzeuki5J7f4GJQh3uzWuKXd1Lt8L6fBPWhUWwSwsgbDKmekEuw9YQ1XsURgej1q+C9BVQitO3R8OtAN5pF2MyXqZKGScC8J8OeWdfcsRIKfpHWhQ2HlVQeyCv4Ep3HjFs8gbBYvizM97CFemyUOQsiBPYFjI/scN+MKk8zKnVA1OZizvp5CG0e7ScZMU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnlBSVQvZmxYSUl2dUw2OWJFb1BCb0h1QmZxY01uTFZjQXZQbkI2cStuSzBF?=
 =?utf-8?B?aTNtTXJUeithdWorQmI4NDFVdHFzTHc0aWVHOHV1RjMyVnFwS2JXN2Q3WHBv?=
 =?utf-8?B?M2dRc0x5bW0zVlBwejBaU1JNNTYyeEpKVVlMVEgyYVc5V0JMV2ZGbHhUQXkz?=
 =?utf-8?B?elRVcXpmWll2b25jckEvZFUzYVdRVGJvN0JWTWRJZ1Q2OEZYSDFuNDd0WFBB?=
 =?utf-8?B?Vk84V2xNYjdxQU9CVUhjdjByRVZFeENJd01Qa3BHVVF3aTBDd09YTnlFaG9s?=
 =?utf-8?B?Wm5vRTVRODI1Q2pHUUYybFZjSXhDVGVlZFJYSXF5NE9hTVltZG1scmxqdWRa?=
 =?utf-8?B?ZUJQNlBudnQvTUJuOVg5VDByTUpJNllKOHBMMXV6SjRWN0xjOEx4OU1YTlVi?=
 =?utf-8?B?SWJxNkVnN0hIeW1mcmxRN1BrY0EzU0RSMWRHWFVMVFd2cFc3eEhJL2xLU3p2?=
 =?utf-8?B?U1EvMkNoRk5MRkxyUjNsVG1NcWZXb0c3cXdUcmFaczBEYjZqUVlyREFTbEJZ?=
 =?utf-8?B?N1A2SFExam40dU1KUTRDU0ExRXZtNUtBSFpIQ083enBFNHVkVFU4RC8xODlK?=
 =?utf-8?B?WlZBdkR3V3NwL1pRSkRoR3NUWklyQXp5M3hCR3Jtd1VtWEo0QUhJWFdaT1Bk?=
 =?utf-8?B?YlRxTzRKaFlHd05TNXpxalFwdFIwQk84dFZ0anY3TGpYVy8yRlZwMVNKK052?=
 =?utf-8?B?cUhJOXcva2F0SU1OR3A3bjNTTDF2alMyN2dTbUxCdWsrNDYvSUZJakhudVgy?=
 =?utf-8?B?SkpWRlhOTEh6akVuVmpUclVsdWtuYzBBNUJsYlNnMVBEWWt2cUZPdDM2UWQ4?=
 =?utf-8?B?czd4ZjZXUkdycklrQzZjT3FyeFVCS2ZvTWRqVDN0RGtCU1ZVS3NXZmRCQ09H?=
 =?utf-8?B?emJDcTZpb3lYR3Q5a2drdXpHNDJJWXc5c1NhTlB1TENoODVpYVc2a0U3RXI5?=
 =?utf-8?B?cjBwNVBQc3lFL1dXWkxqdjRIbDJBb1NIOEJSUTNxZkRaR0tyU2c5TERVT29y?=
 =?utf-8?B?bDV6ZVJiWUlkYzdYUE5EWTdDdHZhYjJlWjNxVkpQM1hPWHVHcmhRMi9reDMy?=
 =?utf-8?B?a09OMnJtbEwwWWN2emNkeWVwZ0tLVDZNTTd1SGc5OTI1bGZIZlBOd0I5WVY2?=
 =?utf-8?B?eStaeStoSHlmN1BSemM0alJ5b0xsQWdkNXVHZ3ZzWmNGV2RmbkpSeDg2YlVk?=
 =?utf-8?B?MFZiSE94OGJ3TWVlM2I2ZHlYLzFFK3lVcEwrZ0Q0WmNxNXRSYlc0clR3WWNX?=
 =?utf-8?B?NFRuR1I4SFRUbklxVGl2K3c0SDVLbGlLSWpJZHNMbFVURDNHYWY1cDdtRDJs?=
 =?utf-8?B?RmNGc2ZQRnU2UncvZTFUTE5xNHhsbUM4QVAyMVU5ZjUrS25QbjZvRTNwZ1l2?=
 =?utf-8?B?SCtJWHZyV2F2cmY5dExPdzdzSjNQd2pWNTZSWXE0cDIyWVg2cVdmaXFqSVpW?=
 =?utf-8?B?QmwvZWd1OEU0OXdvdi9WaTBYK21pazZQUGVhRXpPbktmaVh2NVc5aEt5VHlt?=
 =?utf-8?B?dU1DcHZXVnRKV0Q3c0RPcVZNZFpObEhFNkNRc1ZVQWo4K2cvWE5rVE1MMmJt?=
 =?utf-8?B?TE5JVGhyRHZqZzB0VUJ6cTM1cmtKMWhMcWdodmdlaGxSSThzT0hPNTdHNWtm?=
 =?utf-8?B?UkdQcWhDcXlJSzB6SFFvVHhQd3dGSWh0eklRZ3BMWnk5T0xyb1VjaXNhSVAw?=
 =?utf-8?B?VUc1eUpaaU9wOHdUbVI2T2VqQ3VUdkR1b3FLeDZGV3QzVUdXMnFHZEREcm5q?=
 =?utf-8?B?T3hDWDBkOWk0RnRtSGo0VVdHbkFiMzErc0NTZWJEWFhzbHRLeDRXbTBtSjFt?=
 =?utf-8?B?bWxUSlZXU291NUxIVXhBZmJWWWlmOFdRc29XZHJpU0FEVVJtemFYZ1p4OTdF?=
 =?utf-8?B?SDdTczRRNXdFWDlJWmI5SzBlV1pBWlhmNG5EUTNFQmdjekM2RDcvUldLTUQx?=
 =?utf-8?B?d2tlTWhnZHNYMG82UUYwWktqNU15bEV0OHlqb0t3OVJvWm8zMkpHL3VXVlU4?=
 =?utf-8?B?QkhWK2lxdU1DQlJKME5PWUlIbThRRGRZNVM5OXh5bHEvUk9kMWVPdW5Oa3E3?=
 =?utf-8?B?WDF6WUdhQlN1dm82UDZwVWZ5UlQyQlZIUlJDa1MxWE1aVW5YSDF0bmNJM0lp?=
 =?utf-8?B?L3pyTE4yR21XdUh2aDJ2ejlCakJlM1JpWnlkdjRLQW5Ga1p6alZIQ3R1M0Nq?=
 =?utf-8?B?TlRQWVJBVDhLRHpiZ0xySk9MRGhuWis5L1RHS3pmcDA0d2ppRzdKVnlwL1ZP?=
 =?utf-8?B?Ymp4S3AwUE9teGRHOG5LNnF0bkNxQTRybFpQcnZKdEZNMkdaVkRxT0hoaUF5?=
 =?utf-8?B?dFBOOERYYXFQTEo5bkVDN1VIM29ORGd6RkZwYWNGblZ6all2Mko2QT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76041cfb-0667-4fde-2c2c-08df56d19119
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:23:39.3032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gDwCPb8PPJBmEZkLhI9cuoa8fUWLxwZwPwfgnKPUacnrrQ1cuZy38M9uvXzPzttLGHgtrHOmacryPb3OsX9IiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7229
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 15:23:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25325

On 01.12.26 15:15, Quirin Gylstorff wrote:
> deploy-cip-core.sh skipped the upload silently if an expected artifact
> was missing, so the CI job passed and the LAVA tests or the
> reproducible build check failed later with a download error.
> 

This fix logically applied prio to patch 1 already, right? Can we have
it first then?

Jan

> Fail the deploy instead:
> - swus: if the .swu is missing. It is only deployed by the jobs that
>   build update images. A .wic is no longer required for it.
> - wic-partitions: if zstd or the partitions are missing. With this
>   check, tar no longer needs --ignore-failed-read.
> - wic: if a wic image was built, but its .wic.zst or .wic.bmap is
>   missing. Both are checked before the first upload.
> - no-kernel builds without a wic image: if the tarball is missing, as
>   it is the only image.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  scripts/deploy-cip-core.sh | 50 ++++++++++++++++++++++++++------------
>  1 file changed, 35 insertions(+), 15 deletions(-)
> 
> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
> index dc3a222b..bbafcfdb 100755
> --- a/scripts/deploy-cip-core.sh
> +++ b/scripts/deploy-cip-core.sh
> @@ -48,32 +48,52 @@ if [ "${NO_KERNEL}" = "enable" ]; then
>  	BASE_PATH="${BASE_PATH}-nokernel"
>  fi
>  
> -if [ -f "${BASE_PATH}.wic" ]; then
> -	echo "Uploading artifacts..."
> -	if [ "$DEPLOY" = "swus" ]; then
> +if [ "$DEPLOY" = "swus" ]; then
> +	if [ -f "${BASE_PATH}.swu" ]; then
> +		echo "Uploading artifacts..."
>  		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.swu" "${S3_TARGET}"
>  		if [ -f "${BASE_PATH}-broken.swu" ]; then
>  			aws s3 cp --no-progress --acl public-read "${BASE_PATH}-broken.swu" "${S3_TARGET}"
>  		fi
> -	elif [ "$DEPLOY" = "wic-partitions" ]; then
> -		# deploy individual wic partitions, helpful for RB tests
> -		cd build/tmp/deploy/images/"$TARGET"
> -		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
> -		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
> -		cd -
>  	else
> -		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
> -
> -		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
> -			aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TARGET/firmware.bin" "${S3_TARGET}"
> +		echo "swu not found: ${BASE_PATH}.swu" >&2
> +		exit 1
> +	fi
> +elif [ "$DEPLOY" = "wic-partitions" ]; then
> +	# deploy individual wic partitions, helpful for RB tests
> +	command -v zstd >/dev/null || { echo "zstd missing" >&2; exit 1; }
> +	cd build/tmp/deploy/images/"$TARGET"
> +	if ! ls "${BASE_FILENAME}".wic.p* >/dev/null 2>&1; then
> +		echo "no wic partitions found for ${BASE_FILENAME}" >&2
> +		exit 1
> +	fi
> +	tar --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
> +	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
> +	cd -
> +elif [ -f "${BASE_PATH}.wic.zst" ] || [ -f "${BASE_PATH}.wic" ]; then
> +	# a wic image was built, so kas/opt/deploy-zstd.yml must have produced
> +	# the .wic.zst and Isar the .wic.bmap
> +	for f in "${BASE_PATH}.wic.zst" "${BASE_PATH}.wic.bmap"; do
> +		if [ ! -f "$f" ]; then
> +			echo "not found: $f" >&2
> +			exit 1
>  		fi
> +	done
> +	echo "Uploading artifacts..."
> +	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
> +	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
> +
> +	if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
> +		aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TARGET/firmware.bin" "${S3_TARGET}"
>  	fi
>  else
>  	if [ -f "${BASE_PATH}.tar.gz" ]; then
>  		echo "Uploading artifacts..."
>  		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.tar.gz" "${S3_TARGET}"
> +	elif [ "${NO_KERNEL}" = "enable" ]; then
> +		# without wic and kernel, the tarball is the only image
> +		echo "not found: ${BASE_PATH}.tar.gz" >&2
> +		exit 1
>  	fi
>  
>  	if [ "${NO_KERNEL}" = "enable" ]; then


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
