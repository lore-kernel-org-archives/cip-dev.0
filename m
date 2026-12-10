Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24269.1796919075002984416
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:11:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Ueh+5o0/;
 spf=pass (domain: siemens.com, ip: 40.107.159.4, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fl8sM4/ut7wjHQHsE3REhYZxwAvJ9x61hK8IaowfFAfGKxp7RciSRyvjG/KBhmEiDU+pyTSFDc0pjYTJLpRNxa6BcNXdvi62JRTDWE654y8WEiIs9tj84u+DuVdhegJdPUpS2e9IoBaexZcyvhS1H3eQ0h7gdqH+muEmAijHVThdDmFkooVK8Y8Le6M1nAnniDLqNZrLzg+tZCcfLsyxbghIJPIm5GDVb7lmfe54ys6qq2HfguLjWEfkiqiO9N7eAExNMT8nIiY/ftnUuieFUml713sQiF0aFnR8ylkZJFrqqcFJygfm59ENCJPUbMgMcf6BJmEPY7OyDXWiTfCC3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gHdq2C3PpB9FXMiXgah41Ab9/QmUicp+49HHcEoxqOM=;
 b=Ep6Us+Zq0zsXfyg5Qa1uMnsTezGNPPUa0mzF9gBzsYgSLyh4+/8F2B6WlSXc4g0Rn7p/W5eIkFB9rsvXQTWeiiBrdaqIt6zxMk49E5p7owmH658WKobRD6I8UcDcmgbEg6jYtVb93EUbIat4KxHFqCQ5EjwLoWRLyUKOVg0Dl1wzzupqAg2ke2DTtXZHLcNyZ1Znmk5b6qHx/Kh8F1eCzJTahVwOQRTBBhVuxA6aNPbtxkq0EfwtNIS62nPQDT9dOjUTnGAyW38QGjQRfcOG8mXDiu1TqArh00ZsKBfaTBxqyIiRjwjqGFc1uIFw3SXLa8wAGRUMyAf2Y1FUPfMZMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gHdq2C3PpB9FXMiXgah41Ab9/QmUicp+49HHcEoxqOM=;
 b=Ueh+5o0/EXsPQbm84cik6MUaTaZknVHc9v/gbkJLgA1I6eW4M44zv3L8WNDj5mYhYz0oHZtkHvPv+JI0IDbzZizcJSspF24vhOGEDBeqdklTy53tZJeZ9mkpWU+9OrJg74Puvnzn3PICq2yR6SUKW+dPBhsxtQ2lW6j/FXf0TBOp17+VZJs8MhdJR7DMM+j/C0PuSaigwKMMkFVXq8f4/pQXu74w1cdIpiqSabZOKKHy3+nNs5p9coITVUCDsPdtrW6NiD9+MgiHBaisH+kdtWs9eNIoj17YnTzhPHH0MT5gEqMO9mMAQBz7AC1XdDbn60ccAKTGaTmGYy+XTlT4mQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by FRWPR10MB9292.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:11:10 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:11:10 +0000
Message-ID: <0bd7b651-bf5a-4fbf-8661-33bce30bb22e@siemens.com>
Date: Thu, 10 Dec 2026 17:11:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 02/10] scripts/deploy-cip-core:
 fail on missing artifacts
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-3-quirin.gylstorff@siemens.com>
 <e4937af2-6b1b-433c-bcdb-087086d28dfa@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <e4937af2-6b1b-433c-bcdb-087086d28dfa@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0140.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:95::12) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|FRWPR10MB9292:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7f622515-51e7-4378-ac87-042b1411683b
request-id: a6755f68-eeee-49f3-1db9-08df56d83496
X-MS-Office365-Filtering-Correlation-Id: a6755f68-eeee-49f3-1db9-08df56d83496
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|55112099003|261022105027099003|56012099006|10067099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: yz69Bhpu7x188x+517/3MBhMUg/sxoGzeXwlFnDzzvRnT5bSyn7LtwPkb+09cEZAVAxrR5IygCQ0bOqVGIijl0fzLPAqsHrhlHVWYlPivrmrPAdmRLmB+TaMq3NodivuHWrdQEDRMyjInG+tMKMX+2HYRMPXlYPV21ziBaprNhPgn6UATeQCHlA7vNVuiWGRJH4RI6ddYpaLpulJ1NWzImP6LLEmZ/Yo5Lj+k6pNiuQN56Uz8edFJreSoZT2NNeV8iWVIEubIrPW+tLiqFawXIHsumVQbryjQVzRVCqFJ0YhimVNOkJXhdPEHRIMcVLAZLwJfHPq2EBnPV4bMPVG9hpELYPWG1GJNEDJnRF8ffaN7Dw1SNZFHyBN/RGITKG/kImaS71vpfeZpb/2aeEIEpnMKpu7JUo2VwMhkf3x0JxZbIKWSx9dFiEW3OFbAcb9hMfsXR1LI+cidxtzb+Q9mZzOGu9TwudLjrjSGnzJeQrkuKGPrYgCmmCRtn9JvSQfjH9MplnYupW1op9//tAespuebH0Aktng9lakN0pGQI130/95MzcZhzsvOKJPBWuExdo8aP/iggU3QenIJZSvdwcKzbqco8GluJREdraLSQXegHxYaSUtbTnM22y2MTOsL57zYfVUCq2F3EYZ3eSkb7LQWxCYw6/bys8DW/RPmKI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(55112099003)(261022105027099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVVvc1hJYkNYM1BKZ0twTTZuLzl0YjZBR3JGcTNZQ2Zudk94SWpRVmFRM3Jk?=
 =?utf-8?B?Y1EydGQ2dkJNMDRsaThOeUJHbEhKRUZ4d1IvOHhiSWhOUnJjak90RHpDMyty?=
 =?utf-8?B?OXVFdVp2NkprVWx5UlRINWVvZkdiZjQ1QktjVFFXYnBQWUhkdGFRVkY1cVJQ?=
 =?utf-8?B?Z1M0Q3EvNC9OSFpYZE51OFJ5TndVNGRONWpoYkJnK29YM3JENk8vd1Y5UjFK?=
 =?utf-8?B?eXNkcWlQdTFUM2VSVzROMk5paWFIcUdrS1JIZG9rNEVqVHVxZzZRc0M2Q1Nx?=
 =?utf-8?B?cG9MK3JJcjE3YXVDRDlpbGcrU21TRUZaVVkvQlFyeldkU0ZKWXdrSUZLN0la?=
 =?utf-8?B?c1FIek9KT0J5ZFRWUTkvVk4xbzlsaStrMVFLeEtiS1R0dll5ZUx1aDlxWFVw?=
 =?utf-8?B?MGJCbXRrU1dTSG1Kc096bUxNUG15d2laTjdEYWtCOWFPN1hheWhpb1BXS0pn?=
 =?utf-8?B?R29jWmRVWDRTQnBQUGZOTDErZ1VaVEhIUDRDL3pkQ3QreFFsSGJPeUxoNHVR?=
 =?utf-8?B?Y2pCUlpselZKMzhyN3hmYlVLRU1ob3YrZUR1S0ZxYm9OR3RMT1lER04zR2RH?=
 =?utf-8?B?RnY5WjZwRnR0US92K1VxQ1NoVGNodzlvL3VUY3BXaktkeG02QjFUdFR1aUha?=
 =?utf-8?B?THRGU1hOSVE1N2pjSUo5MURHWXoxaVJXUmdRM1AvcXYvNHd6NlNWZGNiQWlq?=
 =?utf-8?B?TXNFakpXUnY3VUw4VXFlbHdTZm1UNVNLZ1RlcHpRSzlaQmExRWsxSnZPNXIv?=
 =?utf-8?B?VW5JcW1ZK1ZIYVVmSHJEYUs4b1g0RllXMGVQNmdkR2hiR0NGalFhMktWM1h0?=
 =?utf-8?B?SkFqRVlzY1hKQjQ3S3pyUXpaUGhwNFZLR3ZIZWhFQ2JhT2pML0x2OCtkVDB3?=
 =?utf-8?B?RlVKbnpDVWdIY0lRTFBuWDdMRHBBMlR4M1B5RW5KczJCNHpaSVFUMFVUYk12?=
 =?utf-8?B?TURWRVpOTVNpc0xaUDVidGpSaHZpWjY2RWlZa1V3bDEzN3VNSXFNY0xLL0Zi?=
 =?utf-8?B?dVZLK0lPYnM2cE1iTUQ5SHZjODBrc3RKMDV2VWIzdVo5a3ZKUzFEQXlLRXJS?=
 =?utf-8?B?bWxFdll0MnphcjA5ZlFXQm1yVUdyZDBuaTVwV002amVzd3JqYVo5UkE3YVM5?=
 =?utf-8?B?bmxSMHJSY2VsSWFsaWZjbmZqb080cUoza1VxMWZTdTllQkNJVEFtVGVCdHl4?=
 =?utf-8?B?S1VTSjNWYlZPVmRUenhZRWVtQzYxd2FQMWsvZVhVNGNNeTVKdVRCUGErMHVy?=
 =?utf-8?B?WmJ2Nzl2Ynl2ZmszbDQxWG1TWUdRSkhBUVkzMExESXNKL3BKbktPNkgzUis3?=
 =?utf-8?B?b05hUytjTHR1eEF5Z05QR0hIZUs4MGl1a1UrSlJNc1lTU3pXclFxN1c0R3RH?=
 =?utf-8?B?K1JoVU0vbFc4dFBjdktxRWFxcCsxczZYMjJhODJOdkRMOTk4LzJsVHFZRGtw?=
 =?utf-8?B?Y0NuS2srN3grK0FFSW9xMVd0T0o2T1gvWkFTREY4dEgvOWNYd0FDNmEwc0U5?=
 =?utf-8?B?SGdlMWpzdW1paThLZjZVYlRUMHVJRHVxRjJoYlc2NlNJSVdFcGYvOHd0ZU9T?=
 =?utf-8?B?bDY4MjlxbFhSdlR6QWVic2hwK2tGUWR5YkV6NXVDZVNnSFh0U1dUUmxrR2hT?=
 =?utf-8?B?Z3l5SkF0eFgzMXhZeHpuK2hPQzFiWC93VyswbFBuNm5MQ1V4WW9Gc2xHTlRx?=
 =?utf-8?B?MkJTTjFQZ2NiR2N4NkgvbUV2SzYrTmVYeW9GZnVrV2liZGxNMTdCdGhSMXRI?=
 =?utf-8?B?cDlNZlNQUjdUMVhtMm41c05vZFFaOGJhSXJzMFNWK1pzUDlqNm52ZzU4YlRp?=
 =?utf-8?B?UVNMbDJ1ZGxJQ29VdDVUTS9yMU5aY1hnOGp0UnJXUlV0WHd6Nm9zd1MxckhE?=
 =?utf-8?B?dDU4bEhPVkhiRjcraDdKdVVVTXh0NzJjRVBHVU1uUG95VkNBd1FCVlZtWXJw?=
 =?utf-8?B?bTVVdTlCQUgwTmY3c2hvQW5DdGc5ckg2RGk2aUd3K2NRSHFzS2lpZll3ajNY?=
 =?utf-8?B?dmx1aGJaU0ZSbm5Td3JjSnY2TFVwRHN3ZkdNNnhOVlhyUVFPUUg1eTNxOVgv?=
 =?utf-8?B?cDVQaTQza2RlMDVQYkVMeGpMZXhVMngvaVRBS044N29IT3h5cHlybDJ4b2Y3?=
 =?utf-8?B?YkpMMUNpMmJXS3p5Q1NtUEFFbkc5K2kxQVF4NDZwUlVIb3k0ZFliWDFZM1VG?=
 =?utf-8?B?d21iTkY1Z1gwRzdBUmZBdllsRTR6UGwvRERXY0Y0Yk1DcmpGN25HbWVNMXMz?=
 =?utf-8?B?TXlJSnJST21qaStWSHcxcXVETnBFNGhxelh1RzRPZlhHMVNJSFNZcWt5Z20v?=
 =?utf-8?B?ZUpFNUF4REN5VzBnN2hHRWtzL0d3SjFzSEpoNHZTdzJhY3pOeVMyN0FXZzcw?=
 =?utf-8?Q?6kO0tSjkJKRfTPk0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6755f68-eeee-49f3-1db9-08df56d83496
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:11:10.6196
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TDn2T/KjBQwo/l8e1pRjdzYHKES8ZRRXFDQBIfH8u2oggkxKC/iJfLCnMZm0Qqb2MMyjTen1W678CxtJByb5MeUAkpPRc2RAutw9hKZkMMQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9292
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:11:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25332



On 12/10/26 4:23 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> deploy-cip-core.sh skipped the upload silently if an expected artifact
>> was missing, so the CI job passed and the LAVA tests or the
>> reproducible build check failed later with a download error.
>>
> 
> This fix logically applied prio to patch 1 already, right? Can we have
> it first then?
ok i will try to reorder it.

Quirin
> 
> Jan
> 
>> Fail the deploy instead:
>> - swus: if the .swu is missing. It is only deployed by the jobs that
>>    build update images. A .wic is no longer required for it.
>> - wic-partitions: if zstd or the partitions are missing. With this
>>    check, tar no longer needs --ignore-failed-read.
>> - wic: if a wic image was built, but its .wic.zst or .wic.bmap is
>>    missing. Both are checked before the first upload.
>> - no-kernel builds without a wic image: if the tarball is missing, as
>>    it is the only image.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   scripts/deploy-cip-core.sh | 50 ++++++++++++++++++++++++++------------
>>   1 file changed, 35 insertions(+), 15 deletions(-)
>>
>> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
>> index dc3a222b..bbafcfdb 100755
>> --- a/scripts/deploy-cip-core.sh
>> +++ b/scripts/deploy-cip-core.sh
>> @@ -48,32 +48,52 @@ if [ "${NO_KERNEL}" = "enable" ]; then
>>   	BASE_PATH="${BASE_PATH}-nokernel"
>>   fi
>>   
>> -if [ -f "${BASE_PATH}.wic" ]; then
>> -	echo "Uploading artifacts..."
>> -	if [ "$DEPLOY" = "swus" ]; then
>> +if [ "$DEPLOY" = "swus" ]; then
>> +	if [ -f "${BASE_PATH}.swu" ]; then
>> +		echo "Uploading artifacts..."
>>   		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.swu" "${S3_TARGET}"
>>   		if [ -f "${BASE_PATH}-broken.swu" ]; then
>>   			aws s3 cp --no-progress --acl public-read "${BASE_PATH}-broken.swu" "${S3_TARGET}"
>>   		fi
>> -	elif [ "$DEPLOY" = "wic-partitions" ]; then
>> -		# deploy individual wic partitions, helpful for RB tests
>> -		cd build/tmp/deploy/images/"$TARGET"
>> -		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
>> -		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
>> -		cd -
>>   	else
>> -		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
>> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>> -
>> -		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
>> -			aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TARGET/firmware.bin" "${S3_TARGET}"
>> +		echo "swu not found: ${BASE_PATH}.swu" >&2
>> +		exit 1
>> +	fi
>> +elif [ "$DEPLOY" = "wic-partitions" ]; then
>> +	# deploy individual wic partitions, helpful for RB tests
>> +	command -v zstd >/dev/null || { echo "zstd missing" >&2; exit 1; }
>> +	cd build/tmp/deploy/images/"$TARGET"
>> +	if ! ls "${BASE_FILENAME}".wic.p* >/dev/null 2>&1; then
>> +		echo "no wic partitions found for ${BASE_FILENAME}" >&2
>> +		exit 1
>> +	fi
>> +	tar --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
>> +	aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
>> +	cd -
>> +elif [ -f "${BASE_PATH}.wic.zst" ] || [ -f "${BASE_PATH}.wic" ]; then
>> +	# a wic image was built, so kas/opt/deploy-zstd.yml must have produced
>> +	# the .wic.zst and Isar the .wic.bmap
>> +	for f in "${BASE_PATH}.wic.zst" "${BASE_PATH}.wic.bmap"; do
>> +		if [ ! -f "$f" ]; then
>> +			echo "not found: $f" >&2
>> +			exit 1
>>   		fi
>> +	done
>> +	echo "Uploading artifacts..."
>> +	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>> +	aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>> +
>> +	if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
>> +		aws s3 cp --no-progress --acl public-read "build/tmp/deploy/images/$TARGET/firmware.bin" "${S3_TARGET}"
>>   	fi
>>   else
>>   	if [ -f "${BASE_PATH}.tar.gz" ]; then
>>   		echo "Uploading artifacts..."
>>   		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.tar.gz" "${S3_TARGET}"
>> +	elif [ "${NO_KERNEL}" = "enable" ]; then
>> +		# without wic and kernel, the tarball is the only image
>> +		echo "not found: ${BASE_PATH}.tar.gz" >&2
>> +		exit 1
>>   	fi
>>   
>>   	if [ "${NO_KERNEL}" = "enable" ]; then
> 
> 

