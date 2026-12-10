Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26146.1796923091075044427
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:18:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=IBGi00Mz;
 spf=pass (domain: siemens.com, ip: 52.101.72.43, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZhSBzFNwAyeIKRdo/DpRLQWj2qSiUNz0IHxEuI8Dq3hrGQlv1C9Y+4vUC9E6AWZU+pw5Xd72roFnzGD4mlXtd/RJS9ysl63ep2XIyixpzBKZp2Low+bKvyw+gOleSGpuwxucirSKQ/CS/QuHFak2Kr3L6s1fB5HJ/lFiic3OOa8i/hnS4NXgzHkOj8Mlba2X6ScP1AZ/A3PQ386Q6Nn71usjm0pE7FqyKTy1GzADfvXcJ6ty9444IOTIoxKkoU1YhbHQehtMA6qC532P1H9fqYwepedK46V7PCljQLvcNQdRvG6M9bbAsSroKxDUlsMolsF51da05wRyeY4y1Tewvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WLOjTb61ljqhcOC7jvbJ6B7WWk3ipn7ZcF+Vg8fn/fY=;
 b=ktc99uvJ3pxj1+7iku0KqdFmH1/ppx2Rpw2RNMo4XNRfZ0Hyim6Ge+5oNK4qwpTuP/bWxjpuUCjJIFT21yH7yx+UxRQqCc9S5z+rstuGYDsMyVzq38D4ixP7vSBw2dQBj2tY5XXiiQ03t+/6c+alAESaZ60OqMmBLXZBL7yKGYML2N9Cl8neILbRnqbwWvKoMXkjx9Fq9NiclD2hJ0gL3pqlVtAqjFK8QP9/7fJoVSOjiAzx4ZwgCcf8tCC+SOwxbl5UJk2noSiG0MYuCE5PyL67cVjkLEWa/LguBXAuvxx38oIbGl9Yk/0DxKou/QUkEBbbtt2YYZrsXL3cbpbK5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WLOjTb61ljqhcOC7jvbJ6B7WWk3ipn7ZcF+Vg8fn/fY=;
 b=IBGi00MzaY4gE7VhdrYdkMDRi8K8Pz6vtbdzU6kt7uiWq2n4WbgHhSZF9sWxt+yKLV1BawacrUajXeHEVwhLdkUbWNd1h6RZBNPAptBCQj69C+DtGkRhDYVkiLEavv8UAQo+fidvDTIC3rPbeY+aCRabXpy7xj3Rp+Yi6Fgl2zcaKp8t/2roQb4PB8tZSVQHBUBkg+YYcLabrtip47mB7sQu/DnERraDrad6uTIypk8S6tT4wLTsQosK19VjTU7c7QJPeVVYyylCfQ4w7q47N2/t1tE1WuMCKz7QMhYu177Pw6PLusm9NaFnkvPLeIk50eCQ5qBsW8P/4CDXMrH1Dg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DU0PR10MB9263.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 17:18:07 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 17:18:07 +0000
Message-ID: <a4a4df71-a502-450a-a4cc-82ca1fd4645e@siemens.com>
Date: Thu, 10 Dec 2026 18:18:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 01/10] ci: deploy zstd
 compressed wic images
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-2-quirin.gylstorff@siemens.com>
 <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Content-Language: en-US
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <fece0fac-f391-4007-8e11-0605072559ab@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0121.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:97::19) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DU0PR10MB9263:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5ba63b4c-7cdd-4a15-878f-f2cd6d7b0623
request-id: 75d2e985-7f91-4d64-2bc0-08df56e18eca
X-MS-Office365-Filtering-Correlation-Id: 75d2e985-7f91-4d64-2bc0-08df56e18eca
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|55112099003|20052099010|261022115727099003|261022075727099003|261021121427099003|56012099006|261022105027099003|261021123027099003|261022113327099003|261021135927099003|261021130227099003|261028144727099003|261021133027099003|261026140227099003|261026135527099003|261102123227099003|261026121527099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: J/Xi+FmMvtV1ZEX+A4L2Idi+7mf0fxnvkkQIVuQTOHAcgILYR70LfRbxUcgb7IVL2oqUMTFdvkd31rwZM9VxkEqjYMq94nO3tLSKOF01u8dgum2uUhdMipa1SSOeW7yURD8dNDXjxtiYEstU+uHrQTr03wWsS1ufjBTMt3mM6ptwggrF/3MQgQuk4kuCPNJV2IZEwykz3FR2MtzREtbaFTrP3dDZ8HqQAXYo3GGigxmA8yvIARf4i6DHs3v+kRmG+IHaX85HwCBCerIvqpbkNrB2+wiNow/k6QEtxNalbjbYoQJNnTtD8X0AHIeQTuxte6pK5m/huD087eQWbdRsL1BcAIbAyvFiZpJ0wJe6sNx8euKe9rHnyN7u8HiDA4h8zv102MWEsRfXZixpaiOs/aVTGdKQXeu8Zv1Rgp8OefZNCCkqYbMKcJr7XCcytMnkWjrTKPIjgEvn1dQAUSywZ4jF6UhfNpFRgEETjvA2LI2+8BlgnqHehxQNXIwymmLOXHCiaQT5eNuhcQVTHHBT1gzevFeUgstlbdDDiQIwX+Kdk/XkesEi7iE1t9SWej7hqjrN9tAlHBsixCyY9RxQkr1APL2pm0qBnqbaUtZVELhDoBPynjajZJPg1dYaR5ZfuvMHZlcF7XhwlwDHi8G3w6qCkYBwyHvcj/jOIUF9B18=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(55112099003)(20052099010)(261022115727099003)(261022075727099003)(261021121427099003)(56012099006)(261022105027099003)(261021123027099003)(261022113327099003)(261021135927099003)(261021130227099003)(261028144727099003)(261021133027099003)(261026140227099003)(261026135527099003)(261102123227099003)(261026121527099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDJoRGQvV1JPSTBib0tPM2Z0dkwxWU9EUXFQMzlSR3ZtUFdHZk9CZ2NDdjFx?=
 =?utf-8?B?S280VWN2TlJYcWZqNVhXaHNpVVMxbnVlZUw0c05VdWJjSDVYUmNaU05uaCtk?=
 =?utf-8?B?U1dRZGRQMVorZ2Vxb01Ma0dkNXpUY1R4NUZKbWZiWFpGeU9XVEFUbjNJZ0dV?=
 =?utf-8?B?bHhFVHB3ajBYcWdoZWltZWM5bmtVd0N5QWUvNmc0b0tBbno4RFJ5MWQ1SGZB?=
 =?utf-8?B?aGtLSUYyQnNzbzJ5UlZycm5iTjVjZTlITTRMd0RIODVXcmUvN0ROZ0xiUmJC?=
 =?utf-8?B?UVRpek1OaE8xNWhuUXlFQStFY25jTHc3QlhoMXpxeVllSlRZdUFNd2NFMElJ?=
 =?utf-8?B?aHJFekczcnFwMnpSMXdkcncydk5BSDRaMS9HOEVCQTRaeXNhRmZqWGM2RGdv?=
 =?utf-8?B?VEdSaW5SNTYxWEtsTVRuWFRVbDdEd3ZSTWIwUHpkaEJkdndrbERZcGtpOWVw?=
 =?utf-8?B?UnV2NkpBb3IxeFdaMWluYzl6c0pJQ0JzeGc5WVNHbklnYXQwaUNINytWMXJU?=
 =?utf-8?B?Y0cxOU8vOXRNZGxtQmRwUFpzSDUwdTdGa3NzdWQ4K0tMbkVOK0pQTEg0N2lr?=
 =?utf-8?B?ZWU4cUFodkRNWmR0aGlRRGxIK3FTeGFtSjd4bGRpRlVsRWRVZkF0VGdUMzVu?=
 =?utf-8?B?cUhhb3hNR0lTREtCSFkrQmtNeExCUURGSFpnakVEUHpIOFVCNGJuemxpdGVF?=
 =?utf-8?B?M1RKek9yMnRoWUlkdGQ0Z1dvWXZyTG5yZkZIRHhZbWhTd3pla1VEYWJ0eGk0?=
 =?utf-8?B?R2o3L1pJblI2czUwYzgxMHl4WkVhUlcwYWdXQXQ2dnJGdXllOGZzcXRYNkxT?=
 =?utf-8?B?WXJDQWhOQUluYXFtM0pHNTdGVmVsQTFmWDdmdnBVd0paU0tRYXQ1b2NITVZz?=
 =?utf-8?B?MlcyaURGUGd4aHl1VExVZGhMYnJjOTdnRkJuUXVoN2loNDVZQzFBUWhxMUFu?=
 =?utf-8?B?dnArajZiL0JXNU4yUk4vN3U3OGVXZHZPYmZ2L045NkpKc3ZiWWlJZGs1ZDVp?=
 =?utf-8?B?WHZvcFA5b2xJWklYdElidlhPa3ZwR085NGM5a01kbGlITHVZcnUrbm9QTkdp?=
 =?utf-8?B?WkZvT1A0U3pmbi84ZkVsandYbjhiekczTEtLTEs0MXBJRUFoSW84Zjk3Nm5G?=
 =?utf-8?B?UlE1a0FDL2tzbzhRUUIyV0FDeklPMUQwWk9pU05nZFNSc0lreTVZZnN1ZEdt?=
 =?utf-8?B?ZWIrN1p6bDMxYzVLZkp2YWtCZlBEUEVaMGFMZ3JiOEJRNHVzSXVUVWRBelBO?=
 =?utf-8?B?Mlk1eHpqME9LZzkwWE1ncVZ6T21LdjlxK3dzSTdCaWZCNGNVOEdnWEQvU0Ix?=
 =?utf-8?B?Y3ZoQUxGVDAzTFduTS9YTlpsZHF6U21YTU5uQmZySGZHUUVWSnQ4UmM2eVJN?=
 =?utf-8?B?WEZuTEU2STc4TlpCNWJEZVVnYVQyNm9uL3RPc202bEhmd3g1SWNBRUZMVWVV?=
 =?utf-8?B?ZmlLdmFjTWV6S2xlQThoM0V5ejd3Q01vNnJNUFNvNnhVS2NqTW9ZNElBNU04?=
 =?utf-8?B?bmxXYUx3WDgrVWduWVRmLys1RmFQWlpnWkxweU1wSXQ0Z1dFMURacm00Nlcw?=
 =?utf-8?B?bkRGRERRYmR5Qy9hUGNZM2JRQmZid2VrRUV4dDFBUGJkUUd6R3NDSVFrQXZq?=
 =?utf-8?B?NTNsVFZCVlo4QjIrb0JOR0N5MDU4OFZ5d29tbHJCQTV6RG5oTUxzbDJCaEZz?=
 =?utf-8?B?eGR5OWNWZzlQaG9ISVdhSGlDK1o0Mkl1Vzd6dUxlVng2aUNSSnBZeXZONnF6?=
 =?utf-8?B?aDJnZldLMk52a1hIQnpNS0ZzektjNjgvR0RBeG5Sc2NYWGFxNkdoaXphNTdX?=
 =?utf-8?B?TGQ1VUplUjZOMlFkbnc5Z1FXTE9XVjF6NnloRXl6UURZSmxwZlYvK3U0Y0Nv?=
 =?utf-8?B?Wm0yOXNtUU40UlFaL3Q0VktWV1Q4UGJRWWUzYVk1ZSt6MlUvbW1uQ3QyMHBN?=
 =?utf-8?B?Q3NHellNYXVxRmdHS3o3V0pONncrVTk4RldGOEp0d1VRejFkaWNxcndBa1Bk?=
 =?utf-8?B?blcrSlNHeld0OTlndTZrMGIwWVlOTjJaLzZ2QlpDZ1pOVVhXV3J3aGpRTENR?=
 =?utf-8?B?TmtvM1g1WHFpRDhHTXNmSHZOUVBQQW8rV3pIU2IxWEVBMEJZMk9SWW0zM3JV?=
 =?utf-8?B?c2dUYUlQMFVaQmJwcXNTTi80VkYxWHY1Q2JBc1hWZzFyM0I2ZDJ1aUExTXNC?=
 =?utf-8?B?a2xVbGRDM1YrWGcwT2Jvem1Tbnc2SFBuT21xdkt4eCtwUWphMXVyQzRjWFlu?=
 =?utf-8?B?cmhneDZCSUVlSW0rcnZBOFhqbWcwT0NoNUo1ZHcxWWg0Smg4MmxqZk1TcHZx?=
 =?utf-8?B?K1U3WHZIRmlEa3l3czl0ZlVYWVJzSkxxaWsyYXVLMys0V2Jna3Nxd0dZRHVn?=
 =?utf-8?Q?7s29/PuXldqdhmoc=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d2e985-7f91-4d64-2bc0-08df56e18eca
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:18:07.4283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N3iu8DE7vIa/8nu/OIfEyJ9mZZg8eWXsjq+Pu3IZEJIDz0xaHbeVO439qhUlAZ3diW451bKLpkYKglAaXC16q470F4V51yoMj2211E7wO7I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB9263
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:18:16 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25345



On 12/10/26 4:22 PM, Jan Kiszka wrote:
> On 01.12.26 15:15, Quirin Gylstorff wrote:
>> deploy-cip-core.sh compressed the wic images with xz -9 after the build,
>> and every LAVA test run decompressed the image again, which is slow.
>>
>> In CI builds that deploy a wic image, Isar now also produces a .wic.zst
>> through the new kas/opt/deploy-zstd.yml, and the deploy step uploads it
>> without compressing again. Local builds are unchanged. Decompression is
>> about 4.5 times faster (qemu-arm: 2.2 to 2.8 s with xz, 0.5 s with
>> zstd), and the images are slightly larger (qemu-amd64 +0.7 %, qemu-arm
>> +0.5 %, qemu-arm64 +7 %). Switch the wic-partitions archive and the LAVA
>> templates to zstd as well. The M-COM flasher (MTDA) detects the zstd
>> compression from the file extension, as it did for xz.
>>
>> The reproducible build check downloads the deployed files, so it has to
>> change in the same commit. It compares the .wic.zst files directly and
>> decompresses them only if they differ. A difference in the compression
>> alone is not reported as not reproducible, but noted in
>> diffoscope_output.txt. A corrupt archive is reported there as well, and
>> the partitions are still compared.
>>
>> The deployed artifacts change from *.wic.xz and *.tar.xz to *.wic.zst
>> and *.tar.zst.
>>
>> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> ---
>>   .gitlab-ci.yml                               |  3 ++
>>   .reproducible-check-ci.yml                   | 14 +++---
>>   kas/opt/deploy-zstd.yml                      | 19 ++++++++
> 
> Please no extra option. Just switch to zst and be done. It looks like no
> one needs xz anymore.
> 
>>   scripts/deploy-cip-core.sh                   |  9 ++--
>>   scripts/repro-tests.sh                       | 49 ++++++++++++++------
>>   scripts/submit_lava.sh                       |  2 +-
>>   tests/templates/IEC_template.yml             |  4 +-
>>   tests/templates/M-COM-x86.yml                |  2 +-
>>   tests/templates/secureboot_negative_test.yml |  4 +-
>>   tests/templates/secureboot_template.yml      |  4 +-
>>   tests/templates/swupdate_negative_test.yml   |  4 +-
>>   tests/templates/swupdate_template.yml        |  4 +-
>>   12 files changed, 81 insertions(+), 37 deletions(-)
>>   create mode 100644 kas/opt/deploy-zstd.yml
>>
>> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
>> index bf21e744..bb75e27a 100644
>> --- a/.gitlab-ci.yml
>> +++ b/.gitlab-ci.yml
>> @@ -72,6 +72,9 @@ default:
>>       - if [ "${security_test}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/security_test.yml"; fi
>>       - if [ "${swupdate_version}" = "2022.12" ]; then base_yaml="${base_yaml}:kas/opt/swupdate-2022.12.yaml"; fi
>>       - if [ "${no_kernel}" = "enable" ]; then base_yaml="${base_yaml}:kas/opt/no_kernel.yml:kas/opt/targz.yml"; fi
>> +    - case ":${base_yaml}:" in *:kas/opt/deploy-zstd.yml:*) ;; *)
>> +        if [ "${deploy}" = "enable" ] && [ "${no_kernel}" != "enable" ]; then base_yaml="${base_yaml}:kas/opt/deploy-zstd.yml"; fi;;
>> +      esac
>>       - echo "Building ${base_yaml}"
>>       - kas build ${base_yaml}
>>       - if [ "${deploy}" = "enable" ]; then scripts/deploy-cip-core.sh ${release} ${target} ${extension} ${no_kernel} ${dtb} ${CI_PIPELINE_ID} wic; fi
>> diff --git a/.reproducible-check-ci.yml b/.reproducible-check-ci.yml
>> index f8a79527..29e771ca 100644
>> --- a/.reproducible-check-ci.yml
>> +++ b/.reproducible-check-ci.yml
>> @@ -15,7 +15,7 @@
>>   .repro-build:
>>     variables:
>>       use_rt: disable
>> -    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml"
>> +    base_yaml: "kas-cip.yml:kas/board/${target}.yml:kas/opt/reproducible.yml:kas/opt/deploy-zstd.yml"
>>       release: trixie
>>       # This target include base + swupdate + secureboot + security
>>       extension: security
>> @@ -64,7 +64,7 @@
>>       extension: security
>>       image_base: "cip-core-image-cip-core"
>>     before_script:
>> -    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget
>> +    - apt update && DEBIAN_FRONTEND=noninteractive apt install -y diffoscope wget zstd
>>     script:
>>       - if [ "${extension}" = "security" ]; then
>>           image_base="cip-core-image-security-cip-core";
>> @@ -76,12 +76,12 @@
>>           local base_url="${BASE_S3_URL}/${CI_COMMIT_REF_SLUG}/${target}/rb/build${build_num}";
>>   
>>           mkdir -p "$dir";
>> -        wget "${base_url}/${image_base}-${release}-${target}.wic.xz";
>> -        xz -d ${image_base}-${release}-${target}.wic.xz && mv ${image_base}-${release}-${target}.wic "$dir";
>> +        wget "${base_url}/${image_base}-${release}-${target}.wic.zst";
>> +        mv ${image_base}-${release}-${target}.wic.zst "$dir";
>>   
>> -        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.xz";
>> -        tar -xJf ${image_base}-${release}-${target}-wic-partitions.tar.xz -C "$dir";
>> -        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.xz;
>> +        wget "${base_url}/${image_base}-${release}-${target}-wic-partitions.tar.zst";
>> +        tar -xf ${image_base}-${release}-${target}-wic-partitions.tar.zst -C "$dir";
>> +        rm -f ${image_base}-${release}-${target}-wic-partitions.tar.zst;
>>   
>>           if [ "${extension}" != "none" ]; then
>>             wget "${base_url}/${image_base}-${release}-${target}.swu" && mv ${image_base}-${release}-${target}.swu "$dir";
>> diff --git a/kas/opt/deploy-zstd.yml b/kas/opt/deploy-zstd.yml
>> new file mode 100644
>> index 00000000..c3fe66cc
>> --- /dev/null
>> +++ b/kas/opt/deploy-zstd.yml
>> @@ -0,0 +1,19 @@
>> +#
>> +# CIP Core, zstd compressed wic image for deployment
>> +#
>> +# Copyright (c) Siemens AG, 2026
>> +#
>> +# Authors:
>> +#  Quirin Gylstorff <quirin.gylstorff@siemens.com>
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# Additionally create a zstd compressed wic image (.wic.zst) for deployment
>> +# by the CI (scripts/deploy-cip-core.sh). Not needed for local builds.
>> +
>> +header:
>> +  version: 23
>> +
>> +local_conf_header:
>> +  deploy-zstd: |
>> +    IMAGE_FSTYPES:append = " wic.zst"
>> diff --git a/scripts/deploy-cip-core.sh b/scripts/deploy-cip-core.sh
>> index fe3ffb77..dc3a222b 100755
>> --- a/scripts/deploy-cip-core.sh
>> +++ b/scripts/deploy-cip-core.sh
>> @@ -58,13 +58,12 @@ if [ -f "${BASE_PATH}.wic" ]; then
>>   	elif [ "$DEPLOY" = "wic-partitions" ]; then
>>   		# deploy individual wic partitions, helpful for RB tests
>>   		cd build/tmp/deploy/images/"$TARGET"
>> -		tar --ignore-failed-read -cJf "${BASE_FILENAME}-wic-partitions.tar.xz" "${BASE_FILENAME}".wic.p*
>> -		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.xz" "${S3_TARGET}"
>> +		tar --ignore-failed-read --zst -cf "${BASE_FILENAME}-wic-partitions.tar.zst" "${BASE_FILENAME}".wic.p*
>> +		aws s3 cp --no-progress --acl public-read "${BASE_FILENAME}-wic-partitions.tar.zst" "${S3_TARGET}"
>>   		cd -
>>   	else
>> -		echo "Compressing $BASE_FILENAME.wic..."
>> -		xz -9 -k -T0 "${BASE_PATH}.wic"
>> -		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.xz" "${S3_TARGET}"
>> +		# kas/opt/deploy-zstd.yml lets Isar build the .wic.zst
>> +		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.zst" "${S3_TARGET}"
>>   		aws s3 cp --no-progress --acl public-read "${BASE_PATH}.wic.bmap" "${S3_TARGET}"
>>   
>>   		if [ -f "build/tmp/deploy/images/$TARGET/firmware.bin" ]; then
>> diff --git a/scripts/repro-tests.sh b/scripts/repro-tests.sh
>> index 4f30c414..cde03c35 100755
>> --- a/scripts/repro-tests.sh
>> +++ b/scripts/repro-tests.sh
>> @@ -112,20 +112,43 @@ if [ -f "${artifacts1}/${swu_file}" ] && [ -f "${artifacts2}/${swu_file}" ]; the
>>   fi
>>   
>>   # compare wic files
>> +# The images are deployed zstd compressed. Compare the compressed files
>> +# first and only decompress if they differ, so that a difference in the
>> +# compression alone is not reported as not reproducible.
>>   res_wic=0
>> -image1_sha256sum=$(sha256sum "${artifacts1}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>> -image2_sha256sum=$(sha256sum "${artifacts2}/${IMAGE_BASE}-${RELEASE}-${TARGET}.wic" | awk '{ print $1 }')
>> -if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${RED}Not-Reproducible${NC}"
>> +wic_file="${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.zst"
>> +if [ ! -f "${artifacts1}/${wic_file}" ] || [ ! -f "${artifacts2}/${wic_file}" ]; then
>> +	echo "${wic_file}: ${RED}missing${NC}" | tee -a diffoscope_output.txt
>>   	res_wic=1
>> -	echo "Running diffoscope on individual partitions..."
>> -	for part_num in $(seq 0 7); do
>> -		part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
>> -		if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
>> -			run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
>> -		fi
>> -	done
>>   else
>> -	echo "${IMAGE_BASE}-${RELEASE}-${TARGET}.wic: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
>> +	image1_sha256sum=$(sha256sum "${artifacts1}/${wic_file}" | awk '{ print $1 }')
>> +	image2_sha256sum=$(sha256sum "${artifacts2}/${wic_file}" | awk '{ print $1 }')
>> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> +		# set -e does not cover pipelines, test the archives first
>> +		if ! zstd -tq "${artifacts1}/${wic_file}" "${artifacts2}/${wic_file}"; then
>> +			# compare the partitions below, they are deployed separately
>> +			echo "${wic_file}: ${RED}corrupt archive${NC}" | tee -a diffoscope_output.txt
>> +		else
>> +			image1_sha256sum=$(zstd -dc "${artifacts1}/${wic_file}" | sha256sum | awk '{ print $1 }')
>> +			image2_sha256sum=$(zstd -dc "${artifacts2}/${wic_file}" | sha256sum | awk '{ print $1 }')
>> +			if [ "$image1_sha256sum" = "$image2_sha256sum" ]; then
>> +				echo "${wic_file}: compressed files differ, content is identical" | \
>> +					tee -a diffoscope_output.txt
>> +			fi
>> +		fi
>> +	fi
>> +	if [ "$image1_sha256sum" != "$image2_sha256sum" ]; then
>> +		echo "${wic_file}: ${RED}Not-Reproducible${NC}" | tee -a diffoscope_output.txt
>> +		res_wic=1
>> +		echo "Running diffoscope on individual partitions..."
>> +		for part_num in $(seq 0 7); do
>> +			part_file=${IMAGE_BASE}-${RELEASE}-${TARGET}.wic.p${part_num}
>> +			if [ -f "${artifacts1}/${part_file}" ] && [ -f "${artifacts2}/${part_file}" ]; then
>> +				run_diffoscope "$part_file" "$artifacts1" "$artifacts2"
>> +			fi
>> +		done
>> +	else
>> +		echo "${wic_file}: ${GREEN}Reproducible${NC}" | tee -a diffoscope_output.txt
>> +	fi
> 
> The changes beyond s/xz/zstd/ are unexpected here and not explained. Can
> you elaborate?
> 

That was a fallout from v1 where all images are only available as 
wic.zstd and not wic. It can be droped.

Quirin
>>   fi
>> -exit $(( res_swu || res_wic ))
>> \ No newline at end of file
>> +exit $(( res_swu || res_wic ))
>> diff --git a/scripts/submit_lava.sh b/scripts/submit_lava.sh
>> index 11f3a5c7..d36aed2e 100755
>> --- a/scripts/submit_lava.sh
>> +++ b/scripts/submit_lava.sh
>> @@ -213,7 +213,7 @@ create_job_mcom () {
>>   	else
>>   		# swupdate -d option does not work on M-COM, so .swu file is deployed to downloads
>>   		grep -A 7 "deploy:" "${job_dir}/${1}_${2}.yml" > "${job_dir}/swupdate_deploy_download.yml"
>> -		sed -i -e "s@flasher@downloads@g" -e "s@wic.xz@swu@g" "${job_dir}/swupdate_deploy_download.yml"
>> +		sed -i -e "s@flasher@downloads@g" -e "s@wic.zst@swu@g" "${job_dir}/swupdate_deploy_download.yml"
>>   		sed -i -e "/actions/r ${job_dir}/swupdate_deploy_download.yml" "${job_dir}/${1}_${2}.yml"
>>   
>>   		# Remove the deploy to download yml file once it is placed in the job definition
>> diff --git a/tests/templates/IEC_template.yml b/tests/templates/IEC_template.yml
>> index dd02bb75..bf7279e1 100644
>> --- a/tests/templates/IEC_template.yml
>> +++ b/tests/templates/IEC_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/M-COM-x86.yml b/tests/templates/M-COM-x86.yml
>> index 107243d0..01adee94 100644
>> --- a/tests/templates/M-COM-x86.yml
>> +++ b/tests/templates/M-COM-x86.yml
>> @@ -31,7 +31,7 @@ actions:
>>       to: flasher
>>       images:
>>         image:
>> -        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.xz
>> +        url: #project_url#/#branch#/x86-uefi/cip-core-image-security-cip-core-#distribution#-x86-uefi.wic.zst
>>   
>>   # BOOT BLOCK
>>   - boot:
>> diff --git a/tests/templates/secureboot_negative_test.yml b/tests/templates/secureboot_negative_test.yml
>> index a8e42268..0814b868 100644
>> --- a/tests/templates/secureboot_negative_test.yml
>> +++ b/tests/templates/secureboot_negative_test.yml
>> @@ -37,8 +37,8 @@ actions:
>>         minutes: 30
>>       images:
>>         system:
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>       postprocess:
>>         docker:
>>           image: debian:bookworm
>> diff --git a/tests/templates/secureboot_template.yml b/tests/templates/secureboot_template.yml
>> index 723adb34..2a150b8f 100644
>> --- a/tests/templates/secureboot_template.yml
>> +++ b/tests/templates/secureboot_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/swupdate_negative_test.yml b/tests/templates/swupdate_negative_test.yml
>> index 70d4d770..950368f1 100644
>> --- a/tests/templates/swupdate_negative_test.yml
>> +++ b/tests/templates/swupdate_negative_test.yml
>> @@ -48,8 +48,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
>> diff --git a/tests/templates/swupdate_template.yml b/tests/templates/swupdate_template.yml
>> index 63b3b10c..cd1c98cb 100644
>> --- a/tests/templates/swupdate_template.yml
>> +++ b/tests/templates/swupdate_template.yml
>> @@ -40,8 +40,8 @@ actions:
>>           image_arg: '-drive file={system},discard=unmap,if=none,id=disk,format=raw -m 1G -serial mon:stdio
>>                       -nographic -netdev user,id=net,hostfwd=tcp:127.0.0.1:22222-:22 -chardev socket,id=chrtpm,path=/tmp/qemu-swtpm.sock
>>                       -tpmdev emulator,id=tpm0,chardev=chrtpm #imageargs#'
>> -        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.xz
>> -        compression: xz
>> +        url: #project_url#/#branch#/#architecture#/cip-core-image-security-cip-core-#distribution#-#architecture#.wic.zst
>> +        compression: zstd
>>   
>>         #Firmware#
>>           #Firmware_args#
> 
> Jan
> 

